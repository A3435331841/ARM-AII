#include "loop_unroll.h"
#include "../../analysis/cfg_utils.h"
#include "../../analysis/dominators.h"
#include "../../analysis/induction_var.h"
#include "../../analysis/loop_info.h"
#include <algorithm>
#include <cstdlib>
#include <cstdio>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace core_ir {

namespace {

bool trace_ = std::getenv("COREIR_LOOP_UNROLL_TRACE") != nullptr;

bool hasCallInLoop(const analysis::NaturalLoop& loop) {
  for (auto* bb : loop.blocks) {
    if (!bb) continue;
    for (auto& inst : bb->instructions()) {
      if (inst->opcode() == Opcode::Call) return true;
    }
  }
  return false;
}

bool hasComplexCF(const analysis::NaturalLoop& loop) {
  for (auto* bb : loop.blocks) {
    if (!bb) continue;
    Instruction* term = bb->terminator();
    if (!term) continue;
    if (term->opcode() == Opcode::CondBr) {
      auto* trueBB = dynamic_cast<BasicBlock*>(term->operand(1));
      auto* falseBB = dynamic_cast<BasicBlock*>(term->operand(2));
      if (!trueBB || !falseBB) return true;
      if (!loop.blocks.count(trueBB) && !loop.blocks.count(falseBB))
        return true;
    }
  }
  return false;
}

bool unrollByFactor(Function* func, const analysis::NaturalLoop& loop,
                    int factor, BasicBlock* preheader) {
  if (!func || !loop.header || loop.latches.empty()) return false;
  if (hasCallInLoop(loop)) return false;
  if (hasComplexCF(loop)) return false;

  auto ivs = analysis::findInductionVars(func, loop);
  if (ivs.empty()) return false;

  Instruction* ivPhi = nullptr;
  int64_t step = 0;
  for (auto& iv : ivs) {
    if (iv.phi && iv.isCanonical && iv.step != 0) {
      ivPhi = iv.phi;
      step = iv.step;
      break;
    }
  }
  if (!ivPhi || step == 0) return false;

  BasicBlock* latch = loop.latches.front();
  bool step1 = (step == 1) || (step == -1);

  BasicBlock* exitBB = nullptr;
  for (auto* succ : loop.header->succs()) {
    if (succ && !loop.blocks.count(succ)) {
      exitBB = succ;
      break;
    }
  }
  if (!exitBB) return false;

  for (int unrollIdx = 1; unrollIdx < factor; ++unrollIdx) {
    std::unordered_map<Value*, Value*> valueMap;
    std::unordered_map<BasicBlock*, BasicBlock*> blockMap;

    for (auto* oldBB : loop.blocks) {
      if (oldBB == loop.header) {
        blockMap[oldBB] = loop.header;
        continue;
      }
      auto* newBB = func->newBlock(oldBB->name() + ".unroll" + std::to_string(unrollIdx));
      blockMap[oldBB] = newBB;
    }

    for (auto* oldBB : loop.blocks) {
      if (oldBB == loop.header) continue;
      BasicBlock* newBB = blockMap[oldBB];
      if (!newBB) continue;

      for (auto& instPtr : oldBB->instructions()) {
        Instruction* src = instPtr.get();
        auto* clone = new Instruction(src->opcode(), src->type(),
                                       src->name() + ".u" + std::to_string(unrollIdx));
        clone->setMemoryInfo(src->memoryElemTy(), src->memorySizeBytes(),
                              src->isArrayObject(), src->dims());
        for (int i = 0; i < src->numOperands(); ++i) {
          Value* op = src->operand(i);
          auto valIt = valueMap.find(op);
          if (valIt != valueMap.end()) {
            clone->addOperand(valIt->second);
          } else if (op == ivPhi) {
            clone->addOperand(ivPhi);
          } else {
            auto* targetBB = dynamic_cast<BasicBlock*>(op);
            if (targetBB) {
              auto blockIt = blockMap.find(targetBB);
              if (blockIt != blockMap.end() && blockIt->second)
                clone->addOperand(blockIt->second);
              else
                clone->addOperand(op);
            } else {
              clone->addOperand(op);
            }
          }
        }
        newBB->pushBack(clone);
        valueMap[src] = clone;
      }
    }

    for (auto* oldBB : loop.blocks) {
      if (oldBB == loop.header) continue;
      BasicBlock* newBB = blockMap[oldBB];
      if (!newBB) continue;

      Instruction* term = newBB->terminator();
      if (!term) continue;
      for (int i = 0; i < term->numOperands(); ++i) {
        auto* targetBB = dynamic_cast<BasicBlock*>(term->operand(i));
        if (targetBB) {
          auto it = blockMap.find(targetBB);
          if (it != blockMap.end() && it->second) {
            term->setOperand(i, it->second);
          } else if (targetBB == latch) {
            term->setOperand(i, latch);
          }
        }
      }
    }

    BasicBlock* firstBody = nullptr;
    for (auto* bb : loop.blocks) {
      if (bb != loop.header) {
        auto it = blockMap.find(bb);
        if (it != blockMap.end() && it->second) {
          firstBody = it->second;
          break;
        }
      }
    }

    if (firstBody) {
      auto* prevLatchTerm = latch->terminator();
      if (prevLatchTerm && prevLatchTerm->opcode() == Opcode::Br &&
          prevLatchTerm->numOperands() == 1 &&
          prevLatchTerm->operand(0) == loop.header) {
        prevLatchTerm->setOperand(0, firstBody);
      }
    }
  }

  if (step1) {
    auto* latchTerm = latch->terminator();
    if (latchTerm && latchTerm->opcode() == Opcode::Br &&
        latchTerm->numOperands() >= 1) {
      if (latchTerm->operand(0) == loop.header) {
        latchTerm->setOperand(0, exitBB);
      }
    }
  }

  func->recomputeCFG();
  return true;
}

struct UnrollStats {
  int unrolled = 0;
};

UnrollStats applyUnrolling(Function* func, int factor) {
  UnrollStats stats;
  if (!func || !func->entryBlock()) return stats;
  if (analysis::instructionCount(func) > 5000) return stats;

  func->recomputeCFG();
  auto reachable = analysis::collectReachableBlocks(func);
  std::vector<BasicBlock*> blocks;
  for (auto& bb : func->blocks()) {
    if (reachable.count(bb.get()))
      blocks.push_back(bb.get());
  }
  if (blocks.empty()) return stats;

  auto doms = analysis::computeDominators(func, blocks, reachable);
  auto loops = analysis::collectNaturalLoops(blocks, doms, reachable);

  std::sort(loops.begin(), loops.end(),
            [](const analysis::NaturalLoop& a, const analysis::NaturalLoop& b) {
              return a.blocks.size() < b.blocks.size();
            });

  std::unordered_set<BasicBlock*> processed;
  for (const auto& loop : loops) {
    if (processed.count(loop.header)) continue;
    if (loop.blocks.size() > 32) continue;

    auto* preheader = analysis::dedicatedPreheader(loop);
    if (!preheader) continue;

    if (unrollByFactor(func, loop, factor, preheader)) {
      processed.insert(loop.header);
      stats.unrolled++;
      if (trace_) {
        std::fprintf(stderr, "[unroll] func=%s loop=%s factor=%d\n",
                     func->name().c_str(), loop.header->name().c_str(), factor);
      }
    }
  }

  return stats;
}

} // namespace

bool applyLoopUnrolling(Module& mod, const LoopUnrollOptions& options) {
  int factor = std::max(2, options.factor);
  if (factor < 2) return false;

  bool changed = false;
  int totalUnrolled = 0;

  for (auto& funcPtr : mod.functions()) {
    auto stats = applyUnrolling(funcPtr.get(), factor);
    if (stats.unrolled > 0) {
      changed = true;
      totalUnrolled += stats.unrolled;
    }
  }

  if (trace_) {
    std::fprintf(stderr, "[unroll] total loops unrolled: %d\n", totalUnrolled);
  }

  return changed;
}

} // namespace core_ir
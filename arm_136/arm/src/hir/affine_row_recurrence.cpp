#include "affine_row_recurrence.h"
#include "../analysis/cfg_utils.h"
#include "../analysis/dominators.h"
#include "../analysis/loop_info.h"
#include <algorithm>
#include <cstdlib>
#include <cstdio>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace hir {

namespace {

using namespace core_ir;

bool isZeroConst(Value* v) {
  if (auto* ci = dynamic_cast<ConstInt*>(v)) return ci->value() == 0;
  if (auto* cf = dynamic_cast<ConstFloat*>(v)) return cf->value() == 0.0f;
  return false;
}

// Local zero-forwarding within a single basic block:
//   store 0, gep(%base, %offset)
//   ...
//   load from same gep
//   ... use load in mul(0, X) + Y → Y
// This is safe because all ops are in the same block.
bool localBlockForward(Module& mod) {
  bool changed = false;
  for (auto& funcPtr : mod.functions()) {
    Function* func = funcPtr.get();
    if (!func) continue;

    for (auto& bbPtr : func->blocks()) {
      BasicBlock* bb = bbPtr.get();
      std::unordered_map<Value*, Value*> lastZeroStore;

      for (auto& instPtr : bb->instructions()) {
        Instruction* inst = instPtr.get();

        if (inst->opcode() == Opcode::Store && inst->numOperands() >= 2) {
          Value* addr = inst->operand(1);
          if (isZeroConst(inst->operand(0))) {
            lastZeroStore[addr] = inst->operand(0);
          } else {
            lastZeroStore.erase(addr);
          }
        } else if (inst->opcode() == Opcode::Load && inst->numOperands() >= 1) {
          Value* addr = inst->operand(0);
          auto it = lastZeroStore.find(addr);
          if (it != lastZeroStore.end()) {
            inst->replaceAllUsesWith(mod.getConstInt(0));
            changed = true;
          }
        }
      }
    }
  }
  return changed;
}

bool foldMulZeroAdd(Module& mod) {
  bool changed = false;
  for (auto& func : mod.functions()) {
    for (auto& bb : func->blocks()) {
      for (auto& instPtr : bb->instructions()) {
        auto* inst = instPtr.get();
        if (inst->type().isVoid()) continue;
        Value* repl = nullptr;

        if (inst->opcode() == Opcode::Mul && inst->numOperands() == 2) {
          if (auto* ci = dynamic_cast<ConstInt*>(inst->operand(0))) {
            if (ci->value() == 0) repl = mod.getConstInt(0);
            else if (ci->value() == 1) repl = inst->operand(1);
          }
          if (!repl) {
            if (auto* ci = dynamic_cast<ConstInt*>(inst->operand(1))) {
              if (ci->value() == 0) repl = mod.getConstInt(0);
              else if (ci->value() == 1) repl = inst->operand(0);
            }
          }
        } else if (inst->opcode() == Opcode::Add && inst->numOperands() == 2) {
          if (auto* ci = dynamic_cast<ConstInt*>(inst->operand(0))) {
            if (ci->value() == 0) repl = inst->operand(1);
          }
          if (!repl) {
            if (auto* ci = dynamic_cast<ConstInt*>(inst->operand(1))) {
              if (ci->value() == 0) repl = inst->operand(0);
            }
          }
        } else if (inst->opcode() == Opcode::FMul && inst->numOperands() == 2) {
          if (auto* cf = dynamic_cast<ConstFloat*>(inst->operand(0))) {
            if (cf->value() == 0.0f) repl = mod.getConstFloat(0.0f);
            else if (cf->value() == 1.0f) repl = inst->operand(1);
          }
          if (!repl) {
            if (auto* cf = dynamic_cast<ConstFloat*>(inst->operand(1))) {
              if (cf->value() == 0.0f) repl = mod.getConstFloat(0.0f);
              else if (cf->value() == 1.0f) repl = inst->operand(0);
            }
          }
        } else if (inst->opcode() == Opcode::FAdd && inst->numOperands() == 2) {
          if (auto* cf = dynamic_cast<ConstFloat*>(inst->operand(0))) {
            if (cf->value() == 0.0f) repl = inst->operand(1);
          }
          if (!repl) {
            if (auto* cf = dynamic_cast<ConstFloat*>(inst->operand(1))) {
              if (cf->value() == 0.0f) repl = inst->operand(0);
            }
          }
        }

        if (repl) {
          inst->replaceAllUsesWith(repl);
          changed = true;
        }
      }
    }
  }
  return changed;
}

bool dce(Module& mod) {
  bool changed = false;
  bool localChanged = true;
  while (localChanged) {
    localChanged = false;
    for (auto& func : mod.functions()) {
      for (auto& bb : func->blocks()) {
        auto& insts = bb->instructions();
        for (auto it = insts.begin(); it != insts.end();) {
          auto* inst = it->get();
          if (!inst->hasSideEffects() && inst->uses().empty()) {
            inst->dropAllOperands();
            it = insts.erase(it);
            changed = true;
            localChanged = true;
          } else {
            ++it;
          }
        }
      }
    }
  }
  return changed;
}

bool applyAffineRowRecurrenceImpl(Module& mod) {
  if (std::getenv("COREIR_DISABLE_AFFINE_ROW_RECURRENCE")) return false;

  bool changed = false;

  changed |= localBlockForward(mod);

  if (changed) {
    for (int i = 0; i < 3; ++i) {
      bool localChanged = false;
      localChanged |= foldMulZeroAdd(mod);
      localChanged |= dce(mod);
      if (!localChanged) break;
    }
  }

  return changed;
}

} // namespace

bool applyAffineRowRecurrence(Module& mod) {
  return applyAffineRowRecurrenceImpl(mod);
}

} // namespace hir
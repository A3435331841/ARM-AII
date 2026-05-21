#include "CodeGen/SelectionDAG/SelectionDAGBuilder.h"
#include "MIR/MIR.h"
#include <unordered_map>

namespace sycc { namespace codegen {

using namespace mir;

static int mtype(Value* v) {
    if (!v) return 0;
    return static_cast<int>(v->type()->kind());
}

SelectionDAG SelectionDAGBuilder::build(mir::Module& module) const {
    SelectionDAG dag(module);
    SDValue chain = dag.root();
    std::unordered_map<Value*, SDValue> valMap;
    int frameIdxCounter = 0;

    for (auto& func : module.functions()) {
        if (func->isDeclaration()) continue;

        for (auto& bb : func->blocks()) {
            for (auto* inst = bb->first(); inst; inst = inst->next()) {
                Op op = inst->op();

                switch (op) {
                case Op::Alloca: {
                    // Alloca → FrameIndex (placeholder; FrameLowering resolves later)
                    auto* ai = static_cast<AllocaInst*>(inst);
                    auto* fi = dag.getFrameIndex(frameIdxCounter++);
                    valMap[ai] = SDValue(fi, 0);
                    break;
                }
                case Op::Load: {
                    auto* li = static_cast<LoadInst*>(inst);
                    auto it = valMap.find(li->pointer());
                    SDValue ptr = (it != valMap.end()) ? it->second : SDValue();
                    auto* ld = dag.getLoad(mtype(li), ptr, chain);
                    valMap[li] = SDValue(ld, 0);
                    chain = SDValue(ld, 0);  // LOAD produces new chain
                    break;
                }
                case Op::Store: {
                    auto* si = static_cast<StoreInst*>(inst);
                    auto itVal = valMap.find(si->value());
                    auto itPtr = valMap.find(si->pointer());
                    SDValue sv = (itVal != valMap.end()) ? itVal->second : SDValue();
                    SDValue sp = (itPtr != valMap.end()) ? itPtr->second : SDValue();
                    auto* st = dag.getStore(sv, sp, chain);
                    chain = SDValue(st, 0);
                    break;
                }
                case Op::Add: case Op::Sub: case Op::Mul:
                case Op::SDiv:
                case Op::Shl: case Op::AShr: case Op::LShr:
                case Op::And: case Op::Or: case Op::Xor: {
                    SDValue l = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    SDValue r = valMap.count(inst->operand(1)) ? valMap[inst->operand(1)] : SDValue();
                    SDNodeKind k;
                    switch (op) {
                        case Op::Add: k = SDNodeKind::ADD; break;
                        case Op::Sub: k = SDNodeKind::SUB; break;
                        case Op::Mul: k = SDNodeKind::MUL; break;
                        case Op::SDiv: k = SDNodeKind::SDIV; break;
                        case Op::Shl: k = SDNodeKind::SHL; break;
                        case Op::AShr: k = SDNodeKind::ASHR; break;
                        case Op::LShr: k = SDNodeKind::LSHR; break;
                        case Op::And: k = SDNodeKind::AND; break;
                        case Op::Or:  k = SDNodeKind::OR; break;
                        case Op::Xor: k = SDNodeKind::XOR; break;
                        default: continue;
                    }
                    auto* n = dag.getNode(k, mtype(inst), {l, r});
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::SRem: {
                    SDValue l = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    SDValue r = valMap.count(inst->operand(1)) ? valMap[inst->operand(1)] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::SREM, mtype(inst), {l, r});
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv: {
                    SDValue l = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    SDValue r = valMap.count(inst->operand(1)) ? valMap[inst->operand(1)] : SDValue();
                    SDNodeKind k;
                    switch (op) {
                        case Op::FAdd: k = SDNodeKind::FADD; break;
                        case Op::FSub: k = SDNodeKind::FSUB; break;
                        case Op::FMul: k = SDNodeKind::FMUL; break;
                        case Op::FDiv: k = SDNodeKind::FDIV; break;
                        default: continue;
                    }
                    auto* n = dag.getNode(k, mtype(inst), {l, r});
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::ICmpEq: case Op::ICmpNe: case Op::ICmpSlt:
                case Op::ICmpSle: case Op::ICmpSgt: case Op::ICmpSge: {
                    SDValue l = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    SDValue r = valMap.count(inst->operand(1)) ? valMap[inst->operand(1)] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::ICMP, mtype(inst), {l, r});
                    n->cmpKind = static_cast<int>(op);
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::FCmpOeq: case Op::FCmpOne: case Op::FCmpOlt:
                case Op::FCmpOle: case Op::FCmpOgt: case Op::FCmpOge: {
                    SDValue l = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    SDValue r = valMap.count(inst->operand(1)) ? valMap[inst->operand(1)] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::FCMP, mtype(inst), {l, r});
                    n->cmpKind = static_cast<int>(op);
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::SIToFP: {
                    SDValue v = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::SITOFP, mtype(inst), {v});
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::FPToSI: {
                    SDValue v = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::FPTOST, mtype(inst), {v});
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::ZExt: {
                    SDValue v = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::ZEXT, mtype(inst), {v});
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::Trunc: {
                    SDValue v = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::TRUNC, mtype(inst), {v});
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::Select: {
                    SDValue c = valMap.count(inst->operand(0)) ? valMap[inst->operand(0)] : SDValue();
                    SDValue t = valMap.count(inst->operand(1)) ? valMap[inst->operand(1)] : SDValue();
                    SDValue f = valMap.count(inst->operand(2)) ? valMap[inst->operand(2)] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::SELECT, mtype(inst), {c, t, f});
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::GEP: {
                    auto* gi = static_cast<GEPInst*>(inst);
                    SDValue ptr = valMap.count(gi->base()) ? valMap[gi->base()] : SDValue();
                    auto* n = dag.getNode(SDNodeKind::GEP, mtype(gi), {ptr});
                    n->gepElementSize = gi->sourceType()->sizeBytes();
                    valMap[gi] = SDValue(n, 0);
                    break;
                }
                case Op::Br: {
                    auto* bi = static_cast<BrInst*>(inst);
                    auto* n = new SDNode(SDNodeKind::BR);
                    n->valueTypes.push_back(-1);
                    n->targetBB = bi->dest();
                    n->chain = chain;
                    chain = SDValue(dag.addNode(std::unique_ptr<SDNode>(n)), 0);
                    break;
                }
                case Op::CondBr: {
                    auto* cbi = static_cast<CondBrInst*>(inst);
                    auto it = valMap.find(cbi->condition());
                    SDValue cond = (it != valMap.end()) ? it->second : SDValue();
                    auto* n = new SDNode(SDNodeKind::BRCC);
                    n->valueTypes.push_back(-1);
                    n->operands.push_back(cond);
                    n->chain = chain;
                    n->targetBB = cbi->trueDest();
                    n->falseBB = cbi->falseDest();
                    chain = SDValue(dag.addNode(std::unique_ptr<SDNode>(n)), 0);
                    break;
                }
                case Op::Ret: {
                    auto* ri = static_cast<RetInst*>(inst);
                    auto* n = new SDNode(SDNodeKind::RET);
                    n->valueTypes.push_back(-1);
                    if (ri->hasValue()) {
                        auto it = valMap.find(ri->value());
                        if (it != valMap.end()) n->operands.push_back(it->second);
                    }
                    n->chain = chain;
                    chain = SDValue(dag.addNode(std::unique_ptr<SDNode>(n)), 0);
                    break;
                }
                case Op::Call: {
                    auto* cl = static_cast<CallInst*>(inst);
                    auto* n = new SDNode(SDNodeKind::CALL);
                    int retType = cl->type() ? mtype(cl) : -1;
                    n->valueTypes.push_back(retType);  // result type (or -1 for void)
                    n->calleeName = cl->callee()->name();
                    // Collect argument SDValues
                    for (unsigned i = 0; i < cl->numArgs(); ++i) {
                        auto* a = cl->arg(i);
                        auto it = valMap.find(a);
                        if (it != valMap.end()) n->operands.push_back(it->second);
                    }
                    n->chain = chain;
                    auto* raw = dag.addNode(std::unique_ptr<SDNode>(n));
                    chain = SDValue(raw, 0);
                    if (retType >= 0) valMap[cl] = SDValue(raw, 0);
                    break;
                }
                case Op::Phi: {
                    // Phi nodes are resolved later; placeholder
                    auto* n = dag.getUndef(mtype(inst));
                    valMap[inst] = SDValue(n, 0);
                    break;
                }
                case Op::BitCast: {
                    if (valMap.count(inst->operand(0))) valMap[inst] = valMap[inst->operand(0)];
                    break;
                }
                default:
                    break;
                }
            }
        }
    }

    dag.setRoot(chain);
    return dag;
}

} } // namespace sycc::codegen

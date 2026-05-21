#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/DomTree.h"
#include "MIR/IRBuilder.h"
#include <unordered_map>

namespace sycc { namespace mir {

// LoopSimplify: canonicalize each natural loop.
//
// Guarantees after this pass:
//   1. Every loop has exactly one preheader: the only predecessor of the
//      header that is outside the loop.
//   2. Every loop has exactly one latch: a single block with a back-edge
//      to the header. Multiple back-edges are merged via a single latch.
//   3. Exit edges go to dedicated exit blocks (each exit block has only
//      predecessors inside the loop).
//
// For v5 we implement case (1): insert a preheader if the loop header has
// multiple non-loop predecessors or the single non-loop pred isn't a pure
// Br-only terminator. Other cases left canonical-by-construction from HIR.

class LoopSimplify2 : public FunctionPassBase {
public:
    const char* name() const override { return "LoopSimplify"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        if (!li || li->loops.empty()) return PreservedAnalyses::all();
        bool any = false;
        for (auto& up : li->loops) {
            Loop* L = up.get();
            std::vector<BasicBlock*> outside;
            for (auto* p : L->header->predecessors()) {
                if (!L->blocks.count(p)) outside.push_back(p);
            }
            if (outside.empty()) continue;
            bool ok = outside.size() == 1;
            if (ok) {
                auto* term = outside[0]->terminator();
                if (!term || term->op() != Op::Br) ok = false;
                else {
                    auto succ = outside[0]->successors();
                    if (succ.size() != 1 || succ[0] != L->header) ok = false;
                }
            }
            if (ok) continue;
            // Insert a new preheader PH.
            auto* PH = f.createBlock(std::string("loop.preheader.") + L->header->name());
            {
                IRBuilder b(PH);
                b.createBr(L->header);
            }
            // Redirect each outside pred's terminator to go to PH instead of header.
            for (auto* p : outside) {
                auto* t = p->terminator();
                if (!t) continue;
                if (auto* br = dynamic_cast<BrInst*>(t)) {
                    if (br->dest() == L->header) br->setDest(PH);
                } else if (auto* cb = dynamic_cast<CondBrInst*>(t)) {
                    if (cb->trueDest() == L->header) cb->setTrueDest(PH);
                    if (cb->falseDest() == L->header) cb->setFalseDest(PH);
                }
            }
            // Fix phi nodes in the header: for each pred in `outside`, rewrite
            // incoming block to PH (but only once — we collapse all outside
            // incomings into a single one from PH, keeping the value of the
            // FIRST one — which is wrong in general when they differ).
            // To stay safe: require all outside preds bring the same incoming
            // value. If they differ, create a phi in PH.
            for (auto* i = L->header->first(); i; i = i->next()) {
                auto* phi = dynamic_cast<PhiInst*>(i);
                if (!phi) break;
                // Collect outside incomings.
                std::vector<unsigned> outIdx;
                for (unsigned k = 0; k < phi->numIncoming(); k++) {
                    if (!L->blocks.count(phi->incomingBlock(k))) outIdx.push_back(k);
                }
                if (outIdx.empty()) continue;
                Value* firstVal = phi->incomingValue(outIdx[0]);
                bool allSame = true;
                for (unsigned k : outIdx) {
                    if (phi->incomingValue(k) != firstVal) { allSame = false; break; }
                }
                if (allSame) {
                    // Remove all outside incomings, add one from PH with firstVal.
                    for (auto it = outIdx.rbegin(); it != outIdx.rend(); ++it) {
                        phi->removeIncoming(*it);
                    }
                    phi->addIncoming(firstVal, PH);
                } else {
                    // Create a phi in PH merging all outside incomings.
                    auto* newPhi = new PhiInst(phi->type());
                    f.trackInst(newPhi);
                    PH->insertBefore(PH->first(), newPhi);
                    for (unsigned k : outIdx) {
                        newPhi->addIncoming(phi->incomingValue(k), phi->incomingBlock(k));
                    }
                    for (auto it = outIdx.rbegin(); it != outIdx.rend(); ++it) {
                        phi->removeIncoming(*it);
                    }
                    phi->addIncoming(newPhi, PH);
                }
            }
            any = true;
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createLoopSimplify2() { return new LoopSimplify2(); }

// LoopRotate: rotate a top-tested while-like loop so the test becomes bottom-tested.
// For v5: stub — while-loop canonical form from HIRLowering works fine with LICM.
class LoopRotate2 : public FunctionPassBase {
public:
    const char* name() const override { return "LoopRotate"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createLoopRotateReal());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createLoopRotate2() { return createLoopRotateReal(); }

} }

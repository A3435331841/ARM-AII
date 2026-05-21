#include "Transforms/Passes.h"
#include "MIR/IRBuilder.h"
#include <cstdio>
#include <vector>

namespace sycc { namespace mir {

// Tail-call elimination (self-recursive only, in tail position).
//
// Matches pattern in a single BB terminating with Ret:
//   %v = call @self(args...)     -> call is immediately followed by
//   ret %v                        -> ret of the call's value (or ret void for
//                                     void-returning self-call)
// Rewrite: copy args back to parameter slots and branch to entry.

class TailCallElim2 : public FunctionPassBase {
public:
    const char* name() const override { return "TailCallElim"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        if (f.isDeclaration() || !f.entry()) return PreservedAnalyses::all();
        struct Candidate {
            BasicBlock* bb = nullptr;
            CallInst* call = nullptr;
            Instruction* exitInst = nullptr;
            BasicBlock* returnBB = nullptr;
        };
        std::vector<Candidate> cands;
        for (auto& bb : f.blocks()) {
            auto* t = bb->terminator();
            if (!t) continue;
            Instruction* prev = t->prev();
            if (!prev) continue;
            auto* c = dynamic_cast<CallInst*>(prev);
            if (!c) continue;
            bool verbose = getenv("SYCC_TCO_VERBOSE") != nullptr;
            if (verbose) {
                fprintf(stderr, "TCO: inspect %s / %s term=%s callee=%s args=%u\n",
                        f.name().c_str(), bb->name().c_str(), opName(t->op()),
                        c->callee() ? c->callee()->name().c_str() : "<null>", c->numArgs());
            }
            if (!c->callee() || c->callee()->name() != f.name()) {
                if (verbose) fprintf(stderr, "TCO: reject non-self\n");
                continue;
            }
            if (c->numArgs() != f.args().size()) {
                if (verbose) fprintf(stderr, "TCO: reject argc mismatch\n");
                continue;
            }
            bool onlyRetUses = true;
            for (auto* u : c->users()) {
                auto* ui = dynamic_cast<Instruction*>(u);
                if (!ui) {
                    if (verbose) fprintf(stderr, "TCO: user <non-inst>\n");
                    onlyRetUses = false;
                    break;
                }
                if (!ui->parent()) continue;
                if (verbose) fprintf(stderr, "TCO: user op=%s\n", opName(ui->op()));
                if (ui->op() == Op::Ret && ui == t) continue;
                if (ui->op() == Op::Phi) continue;
                onlyRetUses = false;
                break;
            }
            if (!onlyRetUses) {
                if (verbose) fprintf(stderr, "TCO: reject extra users\n");
                continue;
            }
            if (auto* r = dynamic_cast<RetInst*>(t)) {
                if (r->hasValue() && r->value() != c) continue;
                if (verbose) {
                    fprintf(stderr, "TCO: direct tail call in %s / %s\n",
                            f.name().c_str(), bb->name().c_str());
                }
                cands.push_back({bb.get(), c, r, nullptr});
                continue;
            }
            auto* br = dynamic_cast<BrInst*>(t);
            if (!br) {
                if (verbose) fprintf(stderr, "TCO: reject non-br tail exit\n");
                continue;
            }
            auto* retBB = br->dest();
            if (!retBB) {
                if (verbose) fprintf(stderr, "TCO: reject null retBB\n");
                continue;
            }
            auto* ret = dynamic_cast<RetInst*>(retBB->terminator());
            if (!ret || !ret->hasValue()) {
                if (verbose) fprintf(stderr, "TCO: reject retBB shape\n");
                continue;
            }
            auto* phi = dynamic_cast<PhiInst*>(ret->value());
            if (!phi || phi->parent() != retBB) {
                if (verbose) fprintf(stderr, "TCO: reject missing return phi\n");
                continue;
            }
            bool matched = false;
            for (unsigned k = 0; k < phi->numIncoming(); k++) {
                if (phi->incomingBlock(k) == bb.get() && phi->incomingValue(k) == c) {
                    matched = true;
                    break;
                }
            }
            if (!matched) {
                if (verbose) fprintf(stderr, "TCO: reject phi incoming mismatch\n");
                continue;
            }
            if (verbose) {
                fprintf(stderr, "TCO: phi-return tail call in %s / %s -> %s\n",
                        f.name().c_str(), bb->name().c_str(), retBB->name().c_str());
            }
            cands.push_back({bb.get(), c, br, retBB});
        }
        if (cands.empty()) return PreservedAnalyses::all();

        BasicBlock* loopHeader = f.entry();
        BasicBlock* start = f.createBlockFront("tco.entry");
        IRBuilder(start).createBr(loopHeader);

        std::vector<PhiInst*> argPhis;
        Instruction* firstNonPhi = loopHeader->first();
        while (firstNonPhi && dynamic_cast<PhiInst*>(firstNonPhi)) {
            firstNonPhi = firstNonPhi->next();
        }
        for (auto& arg : f.args()) {
            auto* phi = new PhiInst(arg->type());
            f.trackInst(phi);
            if (firstNonPhi) loopHeader->insertBefore(firstNonPhi, phi);
            else loopHeader->append(phi);
            phi->addIncoming(arg.get(), start);
            argPhis.push_back(phi);
        }

        for (size_t i = 0; i < f.args().size(); i++) {
            Argument* arg = f.args()[i].get();
            PhiInst* phi = argPhis[i];
            auto users = arg->users();
            for (auto* u : users) {
                if (u == phi) continue;
                for (unsigned k = 0; k < u->numOperands(); k++) {
                    if (u->operand(k) == arg) u->setOperand(k, phi);
                }
            }
        }

        bool any = false;
        for (auto& cand : cands) {
            for (unsigned i = 0; i < cand.call->numArgs(); i++) {
                argPhis[i]->addIncoming(cand.call->arg(i), cand.bb);
            }
            cand.bb->removeInst(cand.call);
            cand.bb->removeInst(cand.exitInst);
            if (cand.returnBB) {
                for (auto* i = cand.returnBB->first(); i; i = i->next()) {
                    auto* phi = dynamic_cast<PhiInst*>(i);
                    if (!phi) break;
                    for (unsigned k = 0; k < phi->numIncoming(); k++) {
                        if (phi->incomingBlock(k) == cand.bb) {
                            phi->removeIncoming(k);
                            break;
                        }
                    }
                }
            }
            auto* br = new BrInst(loopHeader);
            f.trackInst(br);
            cand.bb->append(br);
            any = true;
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createTailCallElim2() { return new TailCallElim2(); }

} }

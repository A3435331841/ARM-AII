#include <cstdlib>
#include <iostream>
#include <memory>
#include <string>
#include <utility>
#include <vector>

#include "analysis/analysis_manager.h"
#include "analysis/cfg.h"
#include "ir/hir.h"
#include "opt/ir_verifier.h"
#include "opt/pass.h"

namespace {

using hir::BasicBlock;
using hir::Function;
using hir::Instr;
using hir::Module;
using hir::Op;

struct CountingCFGAnalysis : public AnalysisResult {
    static AnalysisKey key() { return AnalysisKey::CFG; }

    static int analyze_calls;
    int generation = 0;

    void analyze(const Function&) {
        generation = ++analyze_calls;
    }
};

int CountingCFGAnalysis::analyze_calls = 0;

class NoOpUseCountInvalidatorPass : public Pass {
public:
    std::string name() const override { return "test-usecount-invalidator"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }
    bool run(Function&, AnalysisManager&) override { return false; }
};

class NoOpCFGInvalidatorPass : public Pass {
public:
    std::string name() const override { return "test-cfg-invalidator"; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG; }
    bool run(Function&, AnalysisManager&) override { return false; }
};

class CFGConsumerPass : public Pass {
public:
    explicit CFGConsumerPass(std::vector<const CFGAnalysis*>* seen) : seen_(seen) {}

    std::string name() const override { return "test-cfg-consumer"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }

    bool run(Function& func, AnalysisManager& am) override {
        seen_->push_back(&am.get<CFGAnalysis>(func));
        return false;
    }

private:
    std::vector<const CFGAnalysis*>* seen_;
};

Function makeStraightLineFunction() {
    Function func;
    func.name = "f";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";

    Instr c1;
    c1.op = Op::Copy;
    c1.dest = 1;
    c1.imm = 1;

    Instr c2;
    c2.op = Op::Copy;
    c2.dest = 2;
    c2.imm = 2;

    Instr add;
    add.op = Op::Add;
    add.dest = 3;
    add.args = {1, 2};

    Instr ret;
    ret.op = Op::Ret;
    ret.args = {3};

    entry.instrs = {c1, c2, add, ret};
    func.blocks.push_back(std::move(entry));
    return func;
}

Function makePhiFunction(bool valid_labels) {
    Function func;
    func.name = "phi";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";
    Instr br0;
    br0.op = Op::Br;
    br0.label = "merge";
    entry.instrs = {br0};

    BasicBlock other;
    other.label = "other";
    Instr br1;
    br1.op = Op::Br;
    br1.label = "merge";
    other.instrs = {br1};

    BasicBlock merge;
    merge.label = "merge";
    Instr c1;
    c1.op = Op::Copy;
    c1.dest = 1;
    c1.imm = 1;
    Instr c2;
    c2.op = Op::Copy;
    c2.dest = 2;
    c2.imm = 2;
    Instr phi;
    phi.op = Op::Phi;
    phi.dest = 3;
    phi.args = {1, 2};
    phi.phi_labels = valid_labels ? std::vector<std::string>{"entry", "other"}
                                  : std::vector<std::string>{"entry", "missing"};
    Instr ret;
    ret.op = Op::Ret;
    ret.args = {3};
    merge.instrs = {c1, c2, phi, ret};

    func.blocks = {std::move(entry), std::move(other), std::move(merge)};
    return func;
}

bool expect(bool cond, const std::string& name) {
    if (!cond) {
        std::cerr << "FAIL: " << name << '\n';
        return false;
    }
    return true;
}

bool testAnalysisManagerCachingAndInvalidation() {
    Function func = makeStraightLineFunction();
    AnalysisManager am;

    CountingCFGAnalysis::analyze_calls = 0;
    auto& first = am.get<CountingCFGAnalysis>(func);
    auto& second = am.get<CountingCFGAnalysis>(func);
    if (!expect(&first == &second, "analysis cache returns same object")) return false;
    if (!expect(CountingCFGAnalysis::analyze_calls == 1, "analysis computed once before invalidation")) return false;
    if (!expect(first.generation == 1 && second.generation == 1, "cached analysis keeps original generation")) return false;

    am.invalidate(AnalysisKey::UseCount);
    auto& third = am.get<CountingCFGAnalysis>(func);
    if (!expect(&second == &third, "unrelated invalidation preserves cached analysis")) return false;
    if (!expect(CountingCFGAnalysis::analyze_calls == 1, "unrelated invalidation does not recompute")) return false;
    if (!expect(third.generation == 1, "unrelated invalidation preserves generation")) return false;

    am.invalidate(AnalysisKey::CFG);
    auto& fourth = am.get<CountingCFGAnalysis>(func);
    if (!expect(CountingCFGAnalysis::analyze_calls == 2, "targeted invalidation recomputes analysis")) return false;
    if (!expect(fourth.generation == 2, "targeted invalidation rebuilds analysis")) return false;

    return true;
}

bool testVerifierChecksPhiAndUseDef() {
    Function ok = makePhiFunction(true);
    Function bad_phi = makePhiFunction(false);

    Function bad_use = makeStraightLineFunction();
    bad_use.blocks.front().instrs[2].args[1] = 99;

    Function bad_term = makeStraightLineFunction();
    bad_term.blocks.front().instrs.pop_back();

    if (!expect(verify::verifyFunctionCFGShape(ok), "verifier accepts valid function")) return false;
    if (!expect(!verify::verifyFunctionCFGShape(bad_phi), "verifier rejects bad phi labels")) return false;
    if (!expect(!verify::verifyFunctionCFGShape(bad_use), "verifier rejects undefined use")) return false;
    if (!expect(!verify::verifyFunctionCFGShape(bad_term), "verifier rejects missing terminator")) return false;
    return true;
}

bool testPipelineHonorsFunctionScopedAnalysisReuse() {
    Function func = makeStraightLineFunction();
    std::vector<const CFGAnalysis*> seen;
    AnalysisManager am;

    CFGConsumerPass first(&seen);
    NoOpUseCountInvalidatorPass keep_cfg;
    CFGConsumerPass second(&seen);
    NoOpCFGInvalidatorPass drop_cfg;
    CFGConsumerPass third(&seen);

    first.run(func, am);
    keep_cfg.run(func, am);
    am.invalidate(keep_cfg.invalidates());
    second.run(func, am);
    drop_cfg.run(func, am);
    am.invalidate(drop_cfg.invalidates());
    third.run(func, am);

    if (!expect(seen.size() == 3, "pipeline-style test collected three cfg pointers")) return false;
    if (!expect(seen[0] == seen[1], "function-scoped manager reuses cfg across unrelated invalidation")) return false;
    if (!expect(CountingCFGAnalysis::analyze_calls == 2, "function-scoped manager rebuilds cfg after cfg invalidation")) return false;
    return true;
}

Function makeSimplifyCFGFunction() {
    Function func;
    func.name = "cfg";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";
    Instr c0;
    c0.op = Op::Copy;
    c0.dest = 1;
    c0.imm = 0;
    Instr br0;
    br0.op = Op::Br;
    br0.label = "mid";
    entry.instrs = {c0, br0};

    BasicBlock mid;
    mid.label = "mid";
    Instr br1;
    br1.op = Op::Br;
    br1.label = "exit";
    mid.instrs = {br1};

    BasicBlock dead;
    dead.label = "dead";
    Instr deadc;
    deadc.op = Op::Copy;
    deadc.dest = 2;
    deadc.imm = 7;
    Instr brdead;
    brdead.op = Op::Br;
    brdead.label = "exit";
    dead.instrs = {deadc, brdead};

    BasicBlock exit;
    exit.label = "exit";
    Instr ret;
    ret.op = Op::Ret;
    ret.args = {1};
    exit.instrs = {ret};

    func.blocks = {std::move(entry), std::move(mid), std::move(dead), std::move(exit)};
    return func;
}

bool testDefaultPipelinePassesRealCFGCleanup() {
    Function func = makeSimplifyCFGFunction();
    Module mod;
    mod.funcs.push_back(std::move(func));

    auto pass = PassRegistry::instance().create("PruneUnreachablePass");
    if (!expect(static_cast<bool>(pass), "simplify-cfg pass is registered")) return false;

    AnalysisManager am;
    if (!expect(pass->run(mod.funcs.front(), am), "simplify-cfg changes function with unreachable/empty jump blocks")) return false;
    if (!expect(verify::verifyFunctionCFGShape(mod.funcs.front()), "simplify-cfg keeps function verifiable")) return false;
    if (!expect(mod.funcs.front().blocks.size() == 2, "simplify-cfg removes unreachable and trivial jump blocks")) return false;
    if (!expect(mod.funcs.front().blocks.front().instrs.back().label == "exit", "simplify-cfg rewires branch target to exit")) return false;
    return true;
}

} // namespace

int main() {
    bool ok = true;
    ok = testAnalysisManagerCachingAndInvalidation() && ok;
    ok = testVerifierChecksPhiAndUseDef() && ok;
    ok = testPipelineHonorsFunctionScopedAnalysisReuse() && ok;
    ok = testDefaultPipelinePassesRealCFGCleanup() && ok;
    return ok ? EXIT_SUCCESS : EXIT_FAILURE;
}

#include <cstdlib>
#include <iostream>
#include <memory>
#include <string>

#include "analysis/analysis_manager.h"
#include "analysis/dependence.h"
#include "ir/hir.h"
#include "frontend/lexer.h"
#include "frontend/parser.h"
#include "frontend/sema.h"
#include "ir/hir_builder.h"
#include "ir/loop_registry.h"
#include "lowering/lower_hir_to_loop.h"
#include "lowering/lower_loop_to_affine.h"
#include "opt/ir_verifier.h"
#include "opt/pass.h"

namespace {

using hir::BasicBlock;
using hir::Function;
using hir::Instr;
using hir::Op;

bool expect(bool cond, const std::string& name) {
    if (!cond) {
        std::cerr << "FAIL: " << name << '\n';
        return false;
    }
    return true;
}

Function makeSimpleScalarFunction() {
    Function func;
    func.name = "f";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";

    Instr c2a{Op::Add, 1, {}, common::intTy(), "", 2};
    Instr c2b{Op::Add, 2, {}, common::intTy(), "", 2};
    Instr mul2{Op::Mul, 3, {1, 2}, common::intTy()};
    Instr add2{Op::Add, 4, {3, 1}, common::intTy()};
    Instr ret{Op::Ret, -1, {4}, common::intTy()};
    entry.instrs = {c2a, c2b, mul2, add2, ret};
    func.blocks.push_back(std::move(entry));
    return func;
}

Function makeRotateCandidateFunction() {
    Function func;
    func.name = "rot";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";

    Instr c8{Op::Add, 1, {}, common::intTy(), "", 8};
    Instr x{Op::Add, 2, {}, common::intTy(), "", 7};
    Instr mul{Op::Mul, 3, {2, 1}, common::intTy()};
    Instr ret{Op::Ret, -1, {3}, common::intTy()};
    entry.instrs = {c8, x, mul, ret};
    func.blocks.push_back(std::move(entry));
    return func;
}

Function makePhiFunction() {
    Function func;
    func.name = "phi";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";
    Instr c1{Op::Add, 1, {}, common::intTy(), "", 1};
    Instr br0{Op::Br, -1, {}, common::intTy(), "merge"};
    entry.instrs = {c1, br0};

    BasicBlock merge;
    merge.label = "merge";
    Instr phi;
    phi.op = Op::Phi;
    phi.dest = 2;
    phi.args = {1};
    phi.phi_labels = {"entry"};
    Instr ret{Op::Ret, -1, {2}, common::intTy()};
    merge.instrs = {phi, ret};

    func.blocks = {std::move(entry), std::move(merge)};
    return func;
}

Function makeLoopWithSingleForwardPredFunction() {
    Function func;
    func.name = "single_forward";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";
    Instr c1{Op::Copy, 1, {}, common::intTy(), "", 1};
    Instr c2{Op::Copy, 2, {}, common::intTy(), "", 0};
    Instr br0;
    br0.op = Op::CondBr;
    br0.args = {1};
    br0.label = "header";
    br0.strVal = "exit";
    entry.instrs = {c1, c2, br0};

    BasicBlock header;
    header.label = "header";
    Instr phi;
    phi.op = Op::Phi;
    phi.dest = 3;
    phi.args = {2, 2};
    phi.phi_labels = {"entry", "body"};
    Instr br1;
    br1.op = Op::Br;
    br1.label = "body";
    header.instrs = {phi, br1};

    BasicBlock body;
    body.label = "body";
    Instr br2;
    br2.op = Op::Br;
    br2.label = "header";
    body.instrs = {br2};

    BasicBlock exit;
    exit.label = "exit";
    Instr ret{Op::Ret, -1, {2}, common::intTy()};
    exit.instrs = {ret};

    func.blocks = {std::move(entry), std::move(header), std::move(body), std::move(exit)};
    return func;
}

Function makeLoopWithMultipleForwardPredsFunction() {
    Function func;
    func.name = "multi_forward";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";
    Instr c1{Op::Copy, 1, {}, common::intTy(), "", 1};
    Instr c10{Op::Copy, 10, {}, common::intTy(), "", 10};
    Instr br0;
    br0.op = Op::CondBr;
    br0.args = {1};
    br0.label = "header";
    br0.strVal = "alt";
    entry.instrs = {c1, c10, br0};

    BasicBlock alt;
    alt.label = "alt";
    Instr c20{Op::Copy, 11, {}, common::intTy(), "", 20};
    Instr br1;
    br1.op = Op::Br;
    br1.label = "header";
    alt.instrs = {c20, br1};

    BasicBlock header;
    header.label = "header";
    Instr c30{Op::Copy, 12, {}, common::intTy(), "", 30};
    Instr phi;
    phi.op = Op::Phi;
    phi.dest = 3;
    phi.args = {10, 11, 12};
    phi.phi_labels = {"entry", "alt", "body"};
    Instr br2;
    br2.op = Op::Br;
    br2.label = "body";
    header.instrs = {c30, phi, br2};

    BasicBlock body;
    body.label = "body";
    Instr br3;
    br3.op = Op::Br;
    br3.label = "header";
    body.instrs = {br3};

    BasicBlock exit;
    exit.label = "exit";
    Instr ret{Op::Ret, -1, {3}, common::intTy()};
    exit.instrs = {ret};

    func.blocks = {std::move(entry), std::move(alt), std::move(header), std::move(body), std::move(exit)};
    return func;
}

Function makeFunctionWithTwoMultiForwardLoops() {
    Function func;
    func.name = "two_multi_forward";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";
    Instr c1{Op::Copy, 1, {}, common::intTy(), "", 1};
    Instr br0;
    br0.op = Op::CondBr;
    br0.args = {1};
    br0.label = "header0";
    br0.strVal = "alt0";
    entry.instrs = {c1, br0};

    BasicBlock alt0;
    alt0.label = "alt0";
    Instr br1;
    br1.op = Op::Br;
    br1.label = "header0";
    alt0.instrs = {br1};

    BasicBlock header0;
    header0.label = "header0";
    Instr br2;
    br2.op = Op::Br;
    br2.label = "body0";
    header0.instrs = {br2};

    BasicBlock body0;
    body0.label = "body0";
    Instr br3;
    br3.op = Op::CondBr;
    br3.args = {1};
    br3.label = "header0";
    br3.strVal = "mid";
    body0.instrs = {br3};

    BasicBlock mid;
    mid.label = "mid";
    Instr br4;
    br4.op = Op::CondBr;
    br4.args = {1};
    br4.label = "header1";
    br4.strVal = "alt1";
    mid.instrs = {br4};

    BasicBlock alt1;
    alt1.label = "alt1";
    Instr br5;
    br5.op = Op::Br;
    br5.label = "header1";
    alt1.instrs = {br5};

    BasicBlock header1;
    header1.label = "header1";
    Instr br6;
    br6.op = Op::Br;
    br6.label = "body1";
    header1.instrs = {br6};

    BasicBlock body1;
    body1.label = "body1";
    Instr br7;
    br7.op = Op::CondBr;
    br7.args = {1};
    br7.label = "header1";
    br7.strVal = "exit";
    body1.instrs = {br7};

    BasicBlock exit;
    exit.label = "exit";
    Instr ret{Op::Ret, -1, {1}, common::intTy()};
    exit.instrs = {ret};

    func.blocks = {
        std::move(entry),
        std::move(alt0),
        std::move(header0),
        std::move(body0),
        std::move(mid),
        std::move(alt1),
        std::move(header1),
        std::move(body1),
        std::move(exit),
    };
    return func;
}

Function makeJumpThreadingFunction() {
    Function func;
    func.name = "thread";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";
    Instr c1{Op::Copy, 1, {}, common::intTy(), "", 1};
    Instr br0;
    br0.op = Op::Br;
    br0.label = "mid";
    entry.instrs = {c1, br0};

    BasicBlock mid;
    mid.label = "mid";
    Instr c2{Op::Copy, 2, {}, common::intTy(), "", 1};
    Instr cmp{Op::IEq, 3, {1, 2}, common::intTy()};
    Instr br1;
    br1.op = Op::CondBr;
    br1.args = {3};
    br1.label = "then";
    br1.strVal = "else";
    mid.instrs = {c2, cmp, br1};

    BasicBlock thenBlock;
    thenBlock.label = "then";
    Instr c4{Op::Copy, 4, {}, common::intTy(), "", 7};
    Instr ret0{Op::Ret, -1, {4}, common::intTy()};
    thenBlock.instrs = {c4, ret0};

    BasicBlock elseBlock;
    elseBlock.label = "else";
    Instr c5{Op::Copy, 5, {}, common::intTy(), "", 9};
    Instr ret1{Op::Ret, -1, {5}, common::intTy()};
    elseBlock.instrs = {c5, ret1};

    func.blocks = {std::move(entry), std::move(mid), std::move(thenBlock), std::move(elseBlock)};
    return func;
}

Function makeMergeableCFGFunction() {
    Function func;
    func.name = "merge_cfg";
    func.retType = common::Type{common::PrimType::Int, {}};

    BasicBlock entry;
    entry.label = "entry";
    Instr br0;
    br0.op = Op::Br;
    br0.label = "mid";
    entry.instrs = {br0};

    BasicBlock mid;
    mid.label = "mid";
    Instr c1{Op::Copy, 1, {}, common::intTy(), "", 42};
    Instr br1;
    br1.op = Op::Br;
    br1.label = "exit";
    mid.instrs = {c1, br1};

    BasicBlock dead;
    dead.label = "dead";
    Instr c2{Op::Copy, 2, {}, common::intTy(), "", 0};
    Instr retDead{Op::Ret, -1, {2}, common::intTy()};
    dead.instrs = {c2, retDead};

    BasicBlock exit;
    exit.label = "exit";
    Instr ret{Op::Ret, -1, {1}, common::intTy()};
    exit.instrs = {ret};

    func.blocks = {std::move(entry), std::move(mid), std::move(dead), std::move(exit)};
    return func;
}

bool testEarlyConstFoldAndEarlyCSE() {
    Function func = makeSimpleScalarFunction();
    AnalysisManager am;

    auto earlyFold = PassRegistry::instance().create("EarlyConstFoldPass");
    auto earlyCse = PassRegistry::instance().create("EarlyCSEPass");
    if (!expect(static_cast<bool>(earlyFold), "EarlyConstFoldPass registered")) return false;
    if (!expect(static_cast<bool>(earlyCse), "EarlyCSEPass registered")) return false;

    earlyFold->run(func, am);
    earlyCse->run(func, am);

    bool sawCopyConst = false;
    for (const auto& inst : func.blocks[0].instrs) {
        if (inst.op == Op::Copy && inst.args.empty() && inst.imm == 4) sawCopyConst = true;
    }
    return expect(sawCopyConst, "early fold/cse simplified scalar chain");
}

bool testSimplifyInstPass() {
    Function func = makeSimpleScalarFunction();
    AnalysisManager am;
    auto pass = PassRegistry::instance().create("SimplifyInstPass");
    if (!expect(static_cast<bool>(pass), "SimplifyInstPass registered")) return false;
    pass->run(func, am);

    for (const auto& inst : func.blocks[0].instrs) {
        if (inst.dest == 3) {
            return expect(inst.op == Op::Add, "simplify-inst turns mul-by-2 into add");
        }
    }
    return expect(false, "simplify-inst found target instruction");
}

bool testRotateIdiomPass() {
    Function func = makeRotateCandidateFunction();
    AnalysisManager am;
    auto pass = PassRegistry::instance().create("RotateIdiomPass");
    if (!expect(static_cast<bool>(pass), "RotateIdiomPass registered")) return false;
    pass->run(func, am);

    for (const auto& inst : func.blocks[0].instrs) {
        if (inst.dest == 3) {
            return expect(inst.op == Op::ShiftRemAdd, "rotate-idiom rewrites mul-by-power-of-two");
        }
    }
    return expect(false, "rotate-idiom found target instruction");
}

bool testLowerPhiAndCleanup() {
    Function func = makePhiFunction();
    AnalysisManager am;
    auto lowerPhi = PassRegistry::instance().create("LowerPhiPass");
    auto cleanup = PassRegistry::instance().create("CleanupPipelinePass");
    if (!expect(static_cast<bool>(lowerPhi), "LowerPhiPass registered")) return false;
    if (!expect(static_cast<bool>(cleanup), "CleanupPipelinePass registered")) return false;

    lowerPhi->run(func, am);
    cleanup->run(func, am);

    bool sawPhi = false;
    bool sawCopy = false;
    for (const auto& block : func.blocks) {
        for (const auto& inst : block.instrs) {
            if (inst.op == Op::Phi) sawPhi = true;
            if (inst.op == Op::Copy) sawCopy = true;
        }
    }
    return expect(!sawPhi && sawCopy, "lower-phi removes phi and inserts copy");
}

bool testRuntimeStrideAffineView() {
    const std::string source =
        "int sum(int a[], int n){int i=0; int j=0; int s=0;"
        "while(i<n){j=0; while(j<n){s=s+a[i*n+j]; j=j+1;} i=i+1;}"
        "return s;}"
        "int main(){int b[16]; int i=0; while(i<16){b[i]=i; i=i+1;} return sum(b,4);}";

    lexer::Lexer lex(source);
    parser::Parser par(lex);
    auto ast = par.parse();
    sema::SemAnalyzer sema;
    sema.analyze(ast);
    hir::Builder builder;
    auto mod = builder.build(ast);
    hir::Function* target = nullptr;
    for (auto& func : mod.funcs) {
        if (func.name == "sum") {
            target = &func;
            break;
        }
    }
    if (!target) return expect(false, "runtime-stride test found sum function");
    auto loopView = lowering::lowerHIRToLoop(*target);
    auto affineView = lowering::lowerLoopToAffine(loopView);
    return expect(!affineView.accesses.empty(), "runtime-stride affine access recognized");
}

bool testAddressRecurrencePassRewritesRuntimeStrideLoop() {
    const std::string source =
        "int sum(int a[], int n){int i=0; int j=0; int s=0;"
        "while(i<n){j=0; while(j<n){s=s+a[i*n+j]; j=j+1;} i=i+1;}"
        "return s;}"
        "int main(){int b[16]; int i=0; while(i<16){b[i]=i; i=i+1;} return sum(b,4);}";

    lexer::Lexer lex(source);
    parser::Parser par(lex);
    auto ast = par.parse();
    sema::SemAnalyzer sema;
    sema.analyze(ast);
    hir::Builder builder;
    auto mod = builder.build(ast);
    hir::Function* target = nullptr;
    for (auto& func : mod.funcs) {
        if (func.name == "sum") {
            target = &func;
            break;
        }
    }
    if (!target) return expect(false, "address-recurrence test found sum function");

    auto before = lowering::lowerHIRToLoop(*target);
    const auto& innerLoop = before.loops.back();
    auto& body = target->blocks[innerLoop.body_entry];
    int gepCountBefore = 0;
    for (const auto& inst : body.instrs) {
        if (inst.op == Op::GEP) ++gepCountBefore;
    }

    AnalysisManager am;
    auto pass = PassRegistry::instance().create("AddressRecurrencePass");
    if (!expect(static_cast<bool>(pass), "AddressRecurrencePass registered")) return false;
    bool changed = pass->run(*target, am);
    if (!changed) {
        for (const auto& loop : before.loops) {
            std::cerr << "[debug] loop header=" << loop.header
                      << " preheader=" << loop.preheader
                      << " body=" << loop.body_entry
                      << " latch=" << loop.latch << "\n";
        }
        for (int bi = 0; bi < static_cast<int>(target->blocks.size()); ++bi) {
            const auto& block = target->blocks[bi];
            std::cerr << "[debug] block#" << bi << " " << block.label << "\n";
            for (const auto& inst : block.instrs) {
                std::cerr << "[debug]   op=" << static_cast<int>(inst.op)
                          << " dest=" << inst.dest
                          << " args=[";
                for (size_t i = 0; i < inst.args.size(); ++i) {
                    if (i) std::cerr << ",";
                    std::cerr << inst.args[i];
                }
                std::cerr << "] imm=" << inst.imm << "\n";
            }
        }
    }
    if (!expect(changed, "address-recurrence rewrites runtime-stride loop")) return false;

    auto after = lowering::lowerHIRToLoop(*target);
    const auto& rewrittenInnerLoop = after.loops.back();
    const auto& rewrittenBody = target->blocks[rewrittenInnerLoop.body_entry];

    bool sawPtrLoad = false;
    bool sawPtrStore = false;
    bool sawExtraAlloca = false;
    int gepCountAfter = 0;
    for (const auto& block : target->blocks) {
        for (const auto& inst : block.instrs) {
            if (inst.op == Op::Alloca && inst.imm == 8) sawExtraAlloca = true;
            if (inst.op == Op::Store && inst.funcName == "__addrrec_ptrslot") sawPtrStore = true;
        }
    }
    for (const auto& inst : rewrittenBody.instrs) {
        if (inst.op == Op::Load && inst.funcName == "__addrrec_ptrslot") sawPtrLoad = true;
        if (inst.op == Op::GEP) ++gepCountAfter;
    }

    if (!expect(sawExtraAlloca, "address-recurrence introduces pointer slot alloca")) return false;
    if (!sawPtrStore) {
        for (const auto& block : target->blocks) {
            std::cerr << "[debug] block " << block.label << "\n";
            for (const auto& inst : block.instrs) {
                std::cerr << "[debug]   op=" << static_cast<int>(inst.op)
                          << " dest=" << inst.dest
                          << " args=" << inst.args.size()
                          << " type_is_array=" << (inst.type.isArray() ? 1 : 0)
                          << " imm=" << inst.imm << "\n";
            }
        }
    }
    if (!expect(sawPtrStore, "address-recurrence stores updated pointer through slot")) return false;
    if (!expect(sawPtrLoad, "address-recurrence replaces body gep with pointer load")) return false;
    return expect(gepCountAfter <= gepCountBefore, "address-recurrence does not increase body gep count");
}

bool testRMWPromotionPassRewritesCountedAccumulatorLoop() {
    const std::string source =
        "int main(){int i=0; int acc=0; while(i<4){acc=acc+i; i=i+1;} return acc;}";

    lexer::Lexer lex(source);
    parser::Parser par(lex);
    auto ast = par.parse();
    sema::SemAnalyzer sema;
    sema.analyze(ast);
    hir::Builder builder;
    auto mod = builder.build(ast);
    hir::Function* target = nullptr;
    for (auto& func : mod.funcs) {
        if (func.name == "main") {
            target = &func;
            break;
        }
    }
    if (!target) return expect(false, "rmw-promotion test found main function");

    auto loopView = lowering::lowerHIRToLoop(*target);
    if (!expect(!loopView.loops.empty(), "rmw-promotion test found loop")) return false;
    const auto& loop = loopView.loops.front();

    int candidateAddr = -1;
    for (const auto& inst : target->blocks[loop.body_entry].instrs) {
        if (inst.op != Op::Store || inst.args.size() != 2) continue;
        if (inst.args[0] == loop.index_addr_reg) continue;
        candidateAddr = inst.args[0];
        break;
    }
    if (!expect(candidateAddr > 0, "rmw-promotion test found accumulator address")) return false;

    AnalysisManager am;
    auto pass = PassRegistry::instance().create("RMWPromotionPass");
    if (!expect(static_cast<bool>(pass), "RMWPromotionPass registered")) return false;

    loop::setLoopView(*target, loopView);
    bool changed = pass->run(*target, am);
    loop::clearLoopView(*target);
    if (!expect(changed, "rmw-promotion rewrites accumulator loop")) return false;
    if (!expect(verify::verifyFunctionCFGShape(*target), "rmw-promotion keeps function verifiable")) return false;

    const auto& header = target->blocks[loop.header];
    const auto& body = target->blocks[loop.body_entry];
    const auto& exit = target->blocks[loop.exit];

    bool sawHeaderPhi = false;
    for (const auto& inst : header.instrs) {
        if (inst.op == Op::Phi) {
            sawHeaderPhi = true;
            break;
        }
    }
    if (!expect(sawHeaderPhi, "rmw-promotion inserts header phi")) return false;

    bool sawPreheaderLoad = false;
    for (const auto& inst : target->blocks[loop.preheader].instrs) {
        if (inst.op == Op::Load && inst.args.size() == 1 && inst.args[0] == candidateAddr) {
            sawPreheaderLoad = true;
            break;
        }
    }
    if (!expect(sawPreheaderLoad, "rmw-promotion hoists initial load to preheader")) return false;

    for (const auto& inst : body.instrs) {
        if (inst.op == Op::Load && inst.args.size() == 1 && inst.args[0] == candidateAddr) {
            return expect(false, "rmw-promotion removes accumulator load from loop body");
        }
        if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == candidateAddr) {
            return expect(false, "rmw-promotion removes accumulator store from loop body");
        }
    }

    bool sawExitStore = false;
    for (const auto& inst : exit.instrs) {
        if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == candidateAddr) {
            sawExitStore = true;
            break;
        }
    }
    return expect(sawExitStore, "rmw-promotion sinks final store to exit");
}

bool testLoopUnrollPassFullyUnrollsSmallCountedLoop() {
    const std::string source =
        "int main(){int i=0; int s=0; while(i<4){s=s+i; i=i+1;} return s;}";

    lexer::Lexer lex(source);
    parser::Parser par(lex);
    auto ast = par.parse();
    sema::SemAnalyzer sema;
    sema.analyze(ast);
    hir::Builder builder;
    auto mod = builder.build(ast);
    hir::Function* target = nullptr;
    for (auto& func : mod.funcs) {
        if (func.name == "main") {
            target = &func;
            break;
        }
    }
    if (!target) return expect(false, "loop-unroll test found main function");

    auto loopView = lowering::lowerHIRToLoop(*target);
    if (!expect(loopView.loops.size() == 1, "loop-unroll test found one loop")) return false;
    const auto& loop = loopView.loops.front();
    const int preheaderIdx = loop.preheader;
    const int exitIdx = loop.exit;
    if (!expect(preheaderIdx >= 0 && exitIdx >= 0, "loop-unroll test found preheader and exit")) return false;
    const size_t preheaderSizeBefore = target->blocks[preheaderIdx].instrs.size();

    AnalysisManager am;
    auto pass = PassRegistry::instance().create("LoopUnrollPass");
    if (!expect(static_cast<bool>(pass), "LoopUnrollPass registered")) return false;
    loop::setLoopView(*target, loopView);
    bool changed = pass->run(*target, am);
    loop::clearLoopView(*target);

    if (!expect(changed, "loop-unroll rewrites small counted loop")) return false;
    if (!expect(verify::verifyFunctionCFGShape(*target), "loop-unroll keeps function verifiable")) return false;

    const auto& preheader = target->blocks[preheaderIdx];
    if (!expect(preheader.instrs.size() > preheaderSizeBefore, "loop-unroll grows preheader with cloned payload")) return false;
    if (!expect(preheader.instrs.back().op == Op::Br &&
                preheader.instrs.back().label == target->blocks[exitIdx].label,
                "loop-unroll retargets preheader branch to exit")) return false;

    bool sawConstIter = false;
    for (const auto& inst : preheader.instrs) {
        if (inst.op == Op::Copy && inst.args.empty() && inst.imm >= 0 && inst.imm <= 3) {
            sawConstIter = true;
            break;
        }
    }
    return expect(sawConstIter, "loop-unroll materializes iteration constants in cloned payload");
}

bool testLoopInterchangePassSwapsPerfectNestedCountedLoops() {
    const std::string source =
        "int main(){int a[6]; int i=0,j=0;"
        "while(i<2){j=0;while(j<3){a[i*3+j]=i+j;j=j+1;}i=i+1;}"
        "return 0;}";

    lexer::Lexer lex(source);
    parser::Parser par(lex);
    auto ast = par.parse();
    sema::SemAnalyzer sema;
    sema.analyze(ast);
    hir::Builder builder;
    auto mod = builder.build(ast);
    hir::Function* target = nullptr;
    for (auto& func : mod.funcs) {
        if (func.name == "main") {
            target = &func;
            break;
        }
    }
    if (!target) return expect(false, "loop-interchange test found main function");

    auto loopView = lowering::lowerHIRToLoop(*target);
    if (!expect(loopView.loops.size() == 2, "loop-interchange test found two loops")) return false;

    const loop::CanonicalLoop* outer = nullptr;
    const loop::CanonicalLoop* inner = nullptr;
    for (const auto& desc : loopView.loops) {
        if (desc.depth == 1) outer = &desc;
        if (desc.depth == 2) inner = &desc;
    }
    if (!expect(outer && inner, "loop-interchange test found nested loop depths")) return false;

    auto pass = PassRegistry::instance().create("LoopInterchangePass");
    if (!expect(static_cast<bool>(pass), "LoopInterchangePass registered")) return false;

    const std::string outerHeaderLabel = target->blocks[outer->header].label;
    const std::string outerBodyLabel = target->blocks[outer->body_entry].label;
    const std::string outerLatchLabel = target->blocks[outer->latch].label;
    const std::string outerExitLabel = target->blocks[outer->exit].label;
    const std::string innerHeaderLabel = target->blocks[inner->header].label;
    const std::string innerBodyLabel = target->blocks[inner->body_entry].label;
    const int outerIndexAddr = outer->index_addr_reg;
    const int innerIndexAddr = inner->index_addr_reg;

    AnalysisManager am;
    loop::setLoopView(*target, loopView);
    bool changed = pass->run(*target, am);
    loop::clearLoopView(*target);

    if (!expect(changed, "loop-interchange rewrites perfect nested counted loops")) return false;
    if (!expect(verify::verifyFunctionCFGShape(*target), "loop-interchange keeps function verifiable")) return false;

    const auto& entry = target->blocks[outer->preheader];
    if (!expect(!entry.instrs.empty() && entry.instrs.back().op == Op::Br &&
                entry.instrs.back().label == innerHeaderLabel,
                "loop-interchange retargets entry to old inner header")) return false;

    const auto& oldOuterHeader = target->blocks[outer->header];
    if (!expect(!oldOuterHeader.instrs.empty() && oldOuterHeader.instrs.back().op == Op::CondBr &&
                oldOuterHeader.instrs.back().label == innerBodyLabel &&
                oldOuterHeader.instrs.back().strVal == outerLatchLabel,
                "loop-interchange retargets old outer header as new inner header")) return false;

    const auto& oldInnerHeader = target->blocks[inner->header];
    if (!expect(!oldInnerHeader.instrs.empty() && oldInnerHeader.instrs.back().op == Op::CondBr &&
                oldInnerHeader.instrs.back().label == outerBodyLabel &&
                oldInnerHeader.instrs.back().strVal == outerExitLabel,
                "loop-interchange retargets old inner header as new outer header")) return false;

    bool sawOuterReset = false;
    for (const auto& inst : target->blocks[outer->body_entry].instrs) {
        if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == outerIndexAddr) {
            sawOuterReset = true;
            break;
        }
    }
    if (!expect(sawOuterReset, "loop-interchange resets old outer iv in inner preheader")) return false;

    bool sawInnerBodyUpdateOuter = false;
    for (const auto& inst : target->blocks[inner->body_entry].instrs) {
        if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == outerIndexAddr) {
            sawInnerBodyUpdateOuter = true;
            break;
        }
    }
    if (!expect(sawInnerBodyUpdateOuter, "loop-interchange updates old outer iv in old inner body")) return false;

    bool sawOuterLatchUpdateInner = false;
    for (const auto& inst : target->blocks[outer->latch].instrs) {
        if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == innerIndexAddr) {
            sawOuterLatchUpdateInner = true;
            break;
        }
    }
    return expect(sawOuterLatchUpdateInner, "loop-interchange updates old inner iv in old outer latch");
}

bool testLoopSimplifySkipsSingleForwardPredLoop() {
    Function func = makeLoopWithSingleForwardPredFunction();
    AnalysisManager am;
    auto pass = PassRegistry::instance().create("LoopSimplifyPass");
    if (!expect(static_cast<bool>(pass), "LoopSimplifyPass registered")) return false;

    auto loopView = lowering::lowerHIRToLoop(func);
    loop::setLoopView(func, loopView);
    bool changed = pass->run(func, am);
    loop::clearLoopView(func);

    if (!expect(!changed, "loop-simplify skips loop with single forward predecessor")) return false;
    if (!expect(func.blocks.size() == 4, "loop-simplify does not insert extra block for single forward predecessor")) return false;
    if (!expect(func.blocks[0].instrs.back().label == "header", "entry keeps direct conditional edge to header")) return false;
    return expect(verify::verifyFunctionCFGShape(func), "single-forward loop remains verifiable");
}

bool testLoopSimplifyCreatesPreheaderForMultipleForwardPreds() {
    Function func = makeLoopWithMultipleForwardPredsFunction();
    AnalysisManager am;
    auto pass = PassRegistry::instance().create("LoopSimplifyPass");
    if (!expect(static_cast<bool>(pass), "LoopSimplifyPass registered for multi-forward test")) return false;

    auto loopView = lowering::lowerHIRToLoop(func);
    loop::setLoopView(func, loopView);
    bool changed = pass->run(func, am);
    loop::clearLoopView(func);

    if (!expect(changed, "loop-simplify inserts preheader for multiple forward predecessors")) return false;
    if (!expect(func.blocks.size() == 6, "loop-simplify inserts one preheader block")) return false;
    if (!expect(func.blocks[2].label == "header_ph", "preheader inserted directly before header")) return false;
    if (!expect(func.blocks[0].instrs.back().label == "header_ph", "entry branch retargeted to preheader")) return false;
    if (!expect(func.blocks[1].instrs.back().label == "header_ph", "alt branch retargeted to preheader")) return false;

    const auto& preheader = func.blocks[2];
    if (!expect(preheader.instrs.size() == 2, "preheader contains merge phi and branch")) return false;
    if (!expect(preheader.instrs.front().op == Op::Phi, "preheader starts with phi merge")) return false;
    if (!expect(preheader.instrs.back().op == Op::Br && preheader.instrs.back().label == "header", "preheader branches to original header")) return false;

    const auto& headerPhi = func.blocks[3].instrs[1];
    if (!expect(headerPhi.op == Op::Phi, "header phi preserved after rewrite")) return false;
    if (!expect(headerPhi.phi_labels.size() == 2, "header phi rewired to two incoming labels")) return false;
    if (!expect(headerPhi.phi_labels[0] == "body" && headerPhi.phi_labels[1] == "header_ph", "header phi keeps backedge and merged preheader labels")) return false;

    return expect(verify::verifyFunctionCFGShape(func), "multi-forward loop remains verifiable after simplify");
}

bool testLoopSimplifyHandlesAllLoopsInFunction() {
    Function func = makeFunctionWithTwoMultiForwardLoops();
    AnalysisManager am;
    auto pass = PassRegistry::instance().create("LoopSimplifyPass");
    if (!expect(static_cast<bool>(pass), "LoopSimplifyPass registered for multi-loop test")) return false;

    auto loopView = lowering::lowerHIRToLoop(func);
    loop::setLoopView(func, loopView);
    bool changed = pass->run(func, am);
    loop::clearLoopView(func);

    if (!expect(changed, "loop-simplify changes multi-loop function")) return false;

    int preheaderCount = 0;
    for (const auto& block : func.blocks) {
        if (block.label == "header0_ph" || block.label == "header1_ph")
            ++preheaderCount;
    }
    if (!expect(preheaderCount == 2, "loop-simplify inserts preheaders for both loops in one run")) return false;
    return expect(verify::verifyFunctionCFGShape(func), "multi-loop simplify result remains verifiable");
}

bool testDependenceAnalysisFindsIndependentAffinePairs() {
    const std::string source =
        "int a[8], b[8], c[8];"
        "int main(){int i=0; while(i<8){a[i]=b[i]+c[i]; i=i+1;} return a[0];}";

    lexer::Lexer lex(source);
    parser::Parser par(lex);
    auto ast = par.parse();
    sema::SemAnalyzer sema;
    sema.analyze(ast);
    hir::Builder builder;
    auto mod = builder.build(ast);

    hir::Function* target = nullptr;
    for (auto& func : mod.funcs) {
        if (func.name == "main") {
            target = &func;
            break;
        }
    }
    if (!target) return expect(false, "dependence test found main function");

    AnalysisManager am;
    auto& dep = am.get<DependenceAnalysis>(*target);
    if (!expect(!dep.edges.empty(), "dependence analysis emits affine dependence edges")) return false;

    bool sawIndependent = false;
    for (const auto& edge : dep.edges) {
        if (edge.independent) {
            sawIndependent = true;
            break;
        }
    }
    return expect(sawIndependent, "dependence analysis marks distinct array accesses independent");
}

bool testJumpThreadingPassRedirectsKnownBranch() {
    Function func = makeJumpThreadingFunction();
    AnalysisManager am;
    auto pass = PassRegistry::instance().create("JumpThreadingPass");
    if (!expect(static_cast<bool>(pass), "JumpThreadingPass registered")) return false;

    bool changed = pass->run(func, am);
    if (!expect(changed, "jump-threading rewrites constant branch predecessor")) return false;
    if (!expect(func.blocks.front().instrs.back().op == Op::Br &&
                func.blocks.front().instrs.back().label == "then",
                "jump-threading redirects predecessor to resolved target")) return false;
    return expect(verify::verifyFunctionCFGShape(func), "jump-threading keeps function verifiable");
}

bool testSimplifyCFGPassMergesSinglePredBlock() {
    Function func = makeMergeableCFGFunction();
    AnalysisManager am;
    auto pass = PassRegistry::instance().create("SimplifyCFGPass");
    if (!expect(static_cast<bool>(pass), "SimplifyCFGPass registered")) return false;

    bool changed = pass->run(func, am);
    if (!expect(changed, "simplify-cfg merges trivial single-predecessor block")) return false;
    if (!expect(verify::verifyFunctionCFGShape(func), "simplify-cfg keeps merged cfg verifiable")) return false;
    if (!expect(func.blocks.size() == 1, "simplify-cfg removes merged and unreachable blocks")) return false;

    const auto& entry = func.blocks.front();
    bool sawConst42 = false;
    for (const auto& inst : entry.instrs) {
        if (inst.op == Op::Copy && inst.dest == 1 && inst.imm == 42) {
            sawConst42 = true;
            break;
        }
    }
    return expect(sawConst42, "simplify-cfg hoists merged block instructions into predecessor");
}

} // namespace

int main() {
    bool ok = true;
    ok = testEarlyConstFoldAndEarlyCSE() && ok;
    ok = testSimplifyInstPass() && ok;
    ok = testRotateIdiomPass() && ok;
    ok = testLowerPhiAndCleanup() && ok;
    ok = testRuntimeStrideAffineView() && ok;
    ok = testAddressRecurrencePassRewritesRuntimeStrideLoop() && ok;
    ok = testRMWPromotionPassRewritesCountedAccumulatorLoop() && ok;
    ok = testLoopUnrollPassFullyUnrollsSmallCountedLoop() && ok;
    ok = testLoopInterchangePassSwapsPerfectNestedCountedLoops() && ok;
    ok = testLoopSimplifySkipsSingleForwardPredLoop() && ok;
    ok = testLoopSimplifyCreatesPreheaderForMultipleForwardPreds() && ok;
    ok = testLoopSimplifyHandlesAllLoopsInFunction() && ok;
    ok = testDependenceAnalysisFindsIndependentAffinePairs() && ok;
    ok = testJumpThreadingPassRedirectsKnownBranch() && ok;
    ok = testSimplifyCFGPassMergesSinglePredBlock() && ok;
    return ok ? EXIT_SUCCESS : EXIT_FAILURE;
}

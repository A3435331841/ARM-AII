#include "opt/pass.h"
#include "analysis/analysis_manager.h"
#include "ir/hir.h"
#include "ir/loop_registry.h"
#include "lowering/lower_hir_to_loop.h"
#include "opt/ir_verifier.h"

#include <cstdlib>
#include <stdexcept>

struct Pipeline {
    std::vector<std::string> passes;

    static Pipeline all() {
        Pipeline p;
        p.passes.push_back("Mem2RegPass");
        p.passes.push_back("SimplifyPhiPass");
        p.passes.push_back("DeadPhiElimPass");
        p.passes.push_back("LowerPhiPass");
        p.passes.push_back("EarlyConstFoldPass");
        p.passes.push_back("EarlyCSEPass");
        p.passes.push_back("ConstantFoldPass");
        p.passes.push_back("CopyPropagationPass");
        p.passes.push_back("DCEPass");
        p.passes.push_back("LoadStoreForwardPass");
        p.passes.push_back("DeadStoreElimPass");
        p.passes.push_back("GVNPass");
        p.passes.push_back("PruneUnreachablePass");
        p.passes.push_back("GEPOptimizePass");
        p.passes.push_back("SynthConstArrayPass");
        p.passes.push_back("BitIdiomPass");
        p.passes.push_back("MulDivOptPass");
        p.passes.push_back("RotateIdiomPass");
        p.passes.push_back("IRRewritePass");
        p.passes.push_back("TailCallElimPass");
        p.passes.push_back("TinyHelperInlinePass");
        p.passes.push_back("ReassociatePass");
        p.passes.push_back("SimplifyInstPass");
        p.passes.push_back("GlobalOptPass");
        p.passes.push_back("LICMPass");
        p.passes.push_back("LoopSimplifyPass");
        p.passes.push_back("IndVarSimplifyPass");
        p.passes.push_back("AddressRecurrencePass");
        p.passes.push_back("RMWPromotionPass");
        p.passes.push_back("LoopIdiomPass");
        p.passes.push_back("LoopUnrollPass");
        p.passes.push_back("LoopInterchangePass");
        p.passes.push_back("RegAllocPass");
        p.passes.push_back("CleanupPipelinePass");
        p.passes.push_back("StatsCollectPass");
        return p;
    }
};

static void dumpFunctionForDebug(const hir::Function& func) {
    std::cerr << "[debug] function " << func.name << "\n";
    for (const auto& block : func.blocks) {
        std::cerr << "[debug] block " << block.label << " instrs=" << block.instrs.size() << "\n";
        for (const auto& instr : block.instrs) {
            std::cerr << "[debug]   op=" << static_cast<int>(instr.op)
                      << " dest=" << instr.dest
                      << " args=" << instr.args.size()
                      << " [";
            for (size_t i = 0; i < instr.args.size(); ++i) {
                if (i) std::cerr << ",";
                std::cerr << instr.args[i];
            }
            std::cerr << "]"
                      << " label=" << instr.label
                      << " str=" << instr.strVal
                      << " imm=" << instr.imm << "\n";
        }
    }
}

void PassManager::addPass(std::unique_ptr<Pass> pass) {
    passes_.push_back(std::move(pass));
}

void PassManager::runPipeline(hir::Module& mod) {
    AnalysisManager moduleAM;
    std::vector<AnalysisManager> functionAMs(mod.funcs.size());

    const auto passNames = passes_.empty() ? Pipeline::all().passes : std::vector<std::string>{};
    auto runPass = [&](Pass& pass) {
        pass.run(mod, moduleAM);
        moduleAM.invalidate(pass.invalidates());

        for (size_t i = 0; i < mod.funcs.size(); ++i) {
            auto& func = mod.funcs[i];
            auto& am = functionAMs[i];
            auto loopView = lowering::lowerHIRToLoop(func);
            loop::setLoopView(func, loopView);
            pass.run(func, am);
            loop::clearLoopView(func);
            am.invalidate(pass.invalidates());
            if (!verify::verifyFunctionCFGShape(func)) {
                dumpFunctionForDebug(func);
                throw std::runtime_error("pipeline verifier failed after pass: " + pass.name() + " on function " + func.name);
            }
        }
    };

    int maxPasses = static_cast<int>(passNames.size());
    if (const char* env = std::getenv("COMPILER_MAX_PASSES")) {
        maxPasses = std::min(maxPasses, std::atoi(env));
    }
    for (int pi = 0; pi < maxPasses; ++pi) {
        auto pass = PassRegistry::instance().create(passNames[pi]);
        if (!pass) continue;
        runPass(*pass);
    }

    for (auto& pass : passes_) {
        if (!pass) continue;
        runPass(*pass);
    }
}

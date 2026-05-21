#include "PassManager/PassBuilder.h"

#include "Analysis/AliasAnalysis.h"
#include "Analysis/BlockFrequency.h"
#include "Analysis/BranchProbability.h"
#include "Analysis/CallGraph.h"
#include "Analysis/CostModel.h"
#include "Analysis/DependenceAnalysis.h"
#include "Analysis/DomTree.h"
#include "Analysis/GlobalsModRef.h"
#include "Analysis/LiveIntervals.h"
#include "Analysis/Liveness.h"
#include "Analysis/LoopNestAnalysis.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/MemorySSA.h"
#include "Analysis/ReachingDefinitions.h"
#include "Analysis/SCEV.h"
#include "Transforms/Passes.h"
#include "Transforms/Scalar/PGO.h"
#include "Transforms/Scalar/BitwiseIdiom.h"
#include "Transforms/Scalar/RotateIdiom.h"
#include <cstdlib>
#include <memory>

namespace sycc { namespace mir {

namespace {

bool envFlagEnabled(const char* name) {
    const char* value = std::getenv(name);
    return value && value[0] == '1';
}

} // namespace

void PassBuilder::registerAnalyses(AnalysisManager& am) const {
    (void)subtarget_;
    am.registerFunctionAnalysis<DomTreeAnalysis>(std::make_unique<DomTreeAnalysis>());
    am.registerFunctionAnalysis<PostDomTreeAnalysis>(std::make_unique<PostDomTreeAnalysis>());
    am.registerFunctionAnalysis<LoopInfoAnalysis>(std::make_unique<LoopInfoAnalysis>());
    am.registerFunctionAnalysis<SCEVAnalysis>(std::make_unique<SCEVAnalysis>());
    am.registerFunctionAnalysis<AliasAnalysis>(std::make_unique<AliasAnalysis>());
    am.registerFunctionAnalysis<LivenessAnalysis>(std::make_unique<LivenessAnalysis>());
    am.registerFunctionAnalysis<MemorySSAAnalysis>(std::make_unique<MemorySSAAnalysis>());
    am.registerFunctionAnalysis<LoopNestAnalysisPass>(std::make_unique<LoopNestAnalysisPass>());
    am.registerFunctionAnalysis<LiveIntervalsAnalysis>(std::make_unique<LiveIntervalsAnalysis>());
    am.registerFunctionAnalysis<ReachingDefinitionsAnalysis>(std::make_unique<ReachingDefinitionsAnalysis>());
    am.registerFunctionAnalysis<DependenceAnalysisPass>(std::make_unique<DependenceAnalysisPass>());
    am.registerFunctionAnalysis<BranchProbabilityAnalysis>(std::make_unique<BranchProbabilityAnalysis>());
    am.registerFunctionAnalysis<BlockFrequencyAnalysis>(std::make_unique<BlockFrequencyAnalysis>());
    am.registerFunctionAnalysis<GlobalsModRefAnalysis>(std::make_unique<GlobalsModRefAnalysis>());
    am.registerFunctionAnalysis<CostModelAnalysis>(std::make_unique<CostModelAnalysis>());
    am.registerFunctionAnalysis<ProfileInfoAnalysis>(std::make_unique<ProfileInfoAnalysis>());
    am.registerModuleAnalysis<CallGraphAnalysis>(std::make_unique<CallGraphAnalysis>());
}

PassManager PassBuilder::buildMIRPipeline(OptLevel level) const {
    PassManager pm;
    pm.addFunctionPass(createSimplifyCFG());

    switch (level) {
        case OptLevel::O0:
            break;
        case OptLevel::O1:
            addContestO1Pipeline(pm);
            break;
    }

    return pm;
}

void PassBuilder::addContestO1Pipeline(PassManager& pm) const {
    addEarlyScalarPipeline(pm);
    addLoopAndGlobalPipeline(pm);
    addLateScalarAndVectorPipeline(pm);
}

void PassBuilder::addEarlyScalarPipeline(PassManager& pm) const {
    pm.addFunctionPass(createMem2Reg());
    pm.addFunctionPass(createSimplifyCFG());
    pm.addFunctionPass(createInstCombine());
    pm.addFunctionPass(createBitwiseIdiom());
    pm.addFunctionPass(createRotateIdiom());
    pm.addFunctionPass(createSCCP2());
    pm.addFunctionPass(createLoadStoreElim());
    pm.addFunctionPass(createGVN());
    pm.addFunctionPass(createInstCombine());
    pm.addFunctionPass(createBranchFold());
    pm.addFunctionPass(createDCE());
    pm.addFunctionPass(createADCE());
}

void PassBuilder::addLoopAndGlobalPipeline(PassManager& pm) const {
    pm.addModulePass(createGlobalOpt2());
    pm.addFunctionPass(createLoopSimplify2());
    pm.addFunctionPass(createIndVarSimplify2());
    pm.addFunctionPass(createLICM());
    pm.addFunctionPass(createInstCombine());
    pm.addFunctionPass(createGVN());
    pm.addFunctionPass(createLoadStoreElim());
    pm.addFunctionPass(createPolyhedralTile());
    pm.addFunctionPass(createSimplifyCFG());
    pm.addFunctionPass(createLoopUnroll());
    pm.addFunctionPass(createSimplifyCFG());
    pm.addFunctionPass(createInstCombine());
    pm.addFunctionPass(createDCE());
}

void PassBuilder::addLateScalarAndVectorPipeline(PassManager& pm) const {
    if (std::getenv("SYCC_INLINE")) {
        pm.addModulePass(createInlinerV2());
        pm.addFunctionPass(createSimplifyCFG());
        pm.addFunctionPass(createMem2Reg());
        pm.addFunctionPass(createSimplifyCFG());
    }

    pm.addModulePass(createIPSCCP());
    pm.addModulePass(createDeadArgElimReal());
    pm.addFunctionPass(createInstCombine());
    pm.addFunctionPass(createGVN());
    pm.addFunctionPass(createJumpThreading());
    pm.addFunctionPass(createSimplifyCFG());
    pm.addFunctionPass(createLSR2());
    pm.addFunctionPass(createLICM());
    pm.addFunctionPass(createLoadStoreElim());
    pm.addFunctionPass(createDSE());
    pm.addFunctionPass(createLoopFusion());
    pm.addFunctionPass(createLoopDistribute());
    if (envFlagEnabled("SYCC_ENABLE_PARALLEL")) {
        pm.addFunctionPass(createAutoParallelReal());
    }
    pm.addFunctionPass(createSimplifyCFG());
    pm.addFunctionPass(createLoopUnroll());
    pm.addFunctionPass(createLoopRotateReal());
    pm.addFunctionPass(createLoopVectorize());
    pm.addFunctionPass(createSLPVectorize());
    pm.addFunctionPass(createConstantHoist());
    pm.addFunctionPass(createCVP());
    pm.addFunctionPass(createInstCombine());
    pm.addFunctionPass(createGVN());
    pm.addFunctionPass(createDCE());
    if (std::getenv("SYCC_SCHEDULE")) {
        pm.addFunctionPass(createScheduler());
    }
    if (std::getenv("SYCC_PGO_INSERT")) {
        pm.addFunctionPass(createPGOCounterInsertion());
    }
    pm.addFunctionPass(createTailCallElim2());
}

} } // namespace sycc::mir

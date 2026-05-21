#include "opt/pipeline_groups.h"

std::vector<std::string> PipelineGroups::hirPasses() {
    return {"TailCallElimPass", "TinyHelperInlinePass", "EarlyConstFoldPass", "EarlyCSEPass"};
}

std::vector<std::string> PipelineGroups::loopPasses() {
    return {"LICMPass", "IndVarSimplifyPass", "AddressRecurrencePass", "RMWPromotionPass", "LoopIdiomPass"};
}

std::vector<std::string> PipelineGroups::scfPasses() {
    return {"IfConversionPass"};
}

std::vector<std::string> PipelineGroups::cfPasses() {
    return {
        "JumpThreadingPass",
        "SimplifyCFGPass",
        "Mem2RegPass",
        "SimplifyPhiPass",
        "DeadPhiElimPass",
        "LowerPhiPass",
        "ConstantFoldPass",
        "CopyPropagationPass",
        "DCEPass",
        "LoadStoreForwardPass",
        "DeadStoreElimPass",
        "GEPOptimizePass",
        "SynthConstArrayPass",
        "BitIdiomPass",
        "MulDivOptPass",
        "RotateIdiomPass",
        "IRRewritePass",
        "ReassociatePass",
        "SimplifyInstPass",
        "GlobalOptPass",
        "CleanupPipelinePass",
        "StatsCollectPass",
    };
}

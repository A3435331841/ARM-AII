#pragma once
#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>
namespace sycc { namespace mir {

struct DomTreeResult {
    std::vector<BasicBlock*> rpo;
    std::unordered_map<BasicBlock*, int> rpoIdx;
    std::unordered_map<BasicBlock*, BasicBlock*> idom;
    std::unordered_map<BasicBlock*, std::vector<BasicBlock*>> children;
    std::unordered_map<BasicBlock*, std::vector<BasicBlock*>> df;
    bool dominates(BasicBlock* a, BasicBlock* b) const;
};

class DomTreeAnalysis : public FunctionAnalysis<DomTreeAnalysis, DomTreeResult> {
public:
    DomTreeResult runImpl(Function& f, AnalysisManager& am);
};

struct PostDomTreeResult {
    std::unordered_map<BasicBlock*, BasicBlock*> ipdom;
};
class PostDomTreeAnalysis : public FunctionAnalysis<PostDomTreeAnalysis, PostDomTreeResult> {
public:
    PostDomTreeResult runImpl(Function& f, AnalysisManager& am);
};

} }

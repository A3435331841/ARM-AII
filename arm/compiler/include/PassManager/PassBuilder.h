#pragma once

#include "PassManager/AnalysisManager.h"
#include "PassManager/PassManager.h"
#include "Target/AArch64/AArch64Subtarget.h"

namespace sycc { namespace mir {

class PassBuilder {
public:
    enum class OptLevel { O0, O1 };

    explicit PassBuilder(const aarch64::AArch64Subtarget& subtarget) : subtarget_(subtarget) {}

    void registerAnalyses(AnalysisManager& am) const;
    PassManager buildMIRPipeline(OptLevel level) const;

private:
    void addContestO1Pipeline(PassManager& pm) const;
    void addEarlyScalarPipeline(PassManager& pm) const;
    void addLoopAndGlobalPipeline(PassManager& pm) const;
    void addLateScalarAndVectorPipeline(PassManager& pm) const;

    const aarch64::AArch64Subtarget& subtarget_;
};

} } // namespace sycc::mir

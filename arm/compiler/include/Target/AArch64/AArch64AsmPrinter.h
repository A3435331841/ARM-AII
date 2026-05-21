#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <cstdio>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace sycc { namespace aarch64 {

class AsmPrinter {
public:
    AsmPrinter(mir::Module& m, FILE* out, mir::AnalysisManager* am = nullptr)
        : m_(m), out_(out), am_(am) {}
    void emit();

private:
    mir::Module& m_;
    FILE* out_;
    mir::AnalysisManager* am_ = nullptr;

    mir::Function* curF_ = nullptr;
    std::unordered_map<mir::Value*, int> slot_;
    std::unordered_map<mir::Value*, std::string> reg_;
    std::vector<std::string> calleeSavedIntUsed_;
    std::vector<std::string> calleeSavedFloatUsed_;
    std::unordered_map<std::string, int> csSlot_;
    std::unordered_set<mir::BasicBlock*> reachable_;
    int frameSize_ = 0;
    int outgoingArea_ = 0;
    int reservedBeforeCS_ = 0;
    std::unordered_map<mir::BasicBlock*, std::string> label_;
    int blkCounter_ = 0;
    int trampCounter_ = 0;

    void emitModulePrelude();
    void emitGlobal(mir::GlobalVariable& gv);
    void emitFunction(mir::Function& f);
    void computeReachable(mir::Function& f);
    void allocateSlots(mir::Function& f);
    void tryAllocateRegs(mir::Function& f);
    void emitBlock(mir::BasicBlock& bb);
    void emitInst(mir::Instruction& i);
    void emitTerm(mir::Instruction& i);
    void resolvePhis(mir::BasicBlock* predBB, mir::BasicBlock* targetBB);
    bool tryEmitMAdd(mir::Instruction& i);
    bool isMulFoldedIntoMAdd(mir::Instruction& i) const;
    bool isLoadFoldedIntoMAdd(mir::Instruction& i) const;
    bool isStoreFoldedFromMAdd(mir::Instruction& i) const;
    bool isFoldedIntoTbz(mir::Instruction& i) const;
    mir::Instruction* uniqueActualReachableUser(mir::Instruction& i) const;
    bool hasActualReachableUser(mir::Instruction& i) const;
    bool shouldSkipDeadResult(mir::Instruction& i) const;
    bool blockHasPhis(mir::BasicBlock* bb) const;

    std::string labelOf(mir::BasicBlock* bb);

    void loadInto(mir::Value* v, const char* reg);
    void storeFrom(mir::Value* v, const char* reg);
    void emitLoadSlot(const char* reg, int off);
    void emitStoreSlot(const char* reg, int off);
    void materializeI32(i32 v, const char* dstW);
    void materializeF32(f32 v, const char* dstS);
    void loadGlobalAddr(const std::string& name, const char* dstX);
};

} } // namespace sycc::aarch64

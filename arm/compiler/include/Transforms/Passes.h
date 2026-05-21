#pragma once
#include "PassManager/AnalysisManager.h"
namespace sycc { namespace mir {
// Scalar factory functions.
FunctionPassBase* createSimplifyCFG();
FunctionPassBase* createMem2Reg();
FunctionPassBase* createDCE();
FunctionPassBase* createADCE();
FunctionPassBase* createInstCombine();
FunctionPassBase* createGVN();
FunctionPassBase* createSCCP();
FunctionPassBase* createSCCP2();             // v5
FunctionPassBase* createLoadStoreElim();
FunctionPassBase* createBranchFold();
FunctionPassBase* createTailCallElim();
FunctionPassBase* createTailCallElim2();     // v5
FunctionPassBase* createScheduler();
FunctionPassBase* createJumpThreading();     // v6
FunctionPassBase* createDSE();               // v6
FunctionPassBase* createConstantHoist();     // v6
FunctionPassBase* createCVP();               // v6
FunctionPassBase* createLoopFusion();        // v6
FunctionPassBase* createLoopDistribute();    // v6
FunctionPassBase* createBitwiseIdiom();       // v7
FunctionPassBase* createRotateIdiom();        // v7

// Loop factories.
FunctionPassBase* createLICM();
FunctionPassBase* createLoopSimplify();
FunctionPassBase* createLoopSimplify2();     // v5
FunctionPassBase* createLoopRotate();
FunctionPassBase* createLoopRotate2();       // v5
FunctionPassBase* createLoopRotateReal();    // v6
FunctionPassBase* createLoopUnroll();
FunctionPassBase* createIndVarSimplify();
FunctionPassBase* createIndVarSimplify2();   // v5
FunctionPassBase* createLSR();
FunctionPassBase* createLSR2();              // v5

// Vectorization.
FunctionPassBase* createLoopVectorize();
FunctionPassBase* createLoopVectorizeV2();
FunctionPassBase* createLoopVectorizeReal(); // v5
FunctionPassBase* createSLPVectorize();
FunctionPassBase* createSLPVectorize2();     // v5

// Polyhedral.
FunctionPassBase* createPolyhedralOpt();
FunctionPassBase* createPolyhedralOpt2();    // v5
FunctionPassBase* createPolyhedralTile();    // v6

// Parallel.
FunctionPassBase* createAutoParallelize();
FunctionPassBase* createAutoParallelize2();  // v5
FunctionPassBase* createAutoParallelReal();  // v6

// IPO factories.
ModulePassBase*   createInliner();
ModulePassBase*   createInlinerV2();
ModulePassBase*   createInliner3();          // v6
ModulePassBase*   createGlobalOpt();
ModulePassBase*   createGlobalOpt2();        // v5
ModulePassBase*   createDeadArgElim();
ModulePassBase*   createDeadArgElim2();      // v5
ModulePassBase*   createDeadArgElimReal();   // v6
ModulePassBase*   createIPSCCP();            // v6
} }

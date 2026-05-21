#pragma once

namespace sycc {

struct CompilerOptions {
    bool enablePolyhedral = true;
    bool enableVectorize = true;
    bool enableParallel = true;
    bool enableMachineScheduler = true;

    unsigned a53L1TileSize = 32;
    unsigned maxUnrollFactor = 4;
    unsigned parallelWorkerCount = 2;
};

CompilerOptions defaultCompilerOptions();

} // namespace sycc


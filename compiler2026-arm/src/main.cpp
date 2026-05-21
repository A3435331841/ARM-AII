#include <iostream>
#include <fstream>
#include <sstream>
#include <stdexcept>
#include <string>

#include "frontend/lexer.h"
#include "frontend/parser.h"
#include "frontend/sema.h"
#include "ir/hir.h"
#include "ir/hir_builder.h"
#include "backend/codegen.h"
#include "opt/pass.h"
#include "opt/phase4_trace.h"
#include "opt/pipeline_next.h"
#include <cstdlib>

static std::string readFile(const std::string& path) {
    std::ifstream f(path);
    if (!f) throw std::runtime_error("cannot open: " + path);
    std::stringstream ss; ss << f.rdbuf();
    return ss.str();
}

static void writeFile(const std::string& path, const std::string& content) {
    std::ofstream f(path);
    if (!f) throw std::runtime_error("cannot write: " + path);
    f << content;
}

int main(int argc, char** argv) {
    std::string inputFile, outputFile;
    bool optimize = false;
    bool verbose = false;
    bool sixLayerDemo = false;
    bool phase4Trace = false;

    for (int i = 1; i < argc; i++) {
        std::string arg = argv[i];
        if (arg == "-S") continue;
        if (arg == "-o" && i + 1 < argc) outputFile = argv[++i];
        else if (arg == "-O1") optimize = true;
        else if (arg == "-O0") { optimize = false; }  // 显式 O0
        else if (arg == "-v" || arg == "--verbose") verbose = true;
        else if (arg == "--six-layer-demo") sixLayerDemo = true;
        else if (arg == "--phase4-trace") phase4Trace = true;
        else if (arg[0] != '-') inputFile = arg;
    }

    if (inputFile.empty() || outputFile.empty()) {
        std::cerr << "Usage: compiler -S -o output.s input.sy [-O1]" << std::endl;
        return 1;
    }

    try {
        phase4_trace::setEnabled(phase4Trace);
        phase4_trace::reset();

        // === Phase 1: 前端 ===
        std::string src = readFile(inputFile);
        lexer::Lexer lex(src);
        parser::Parser par(lex);
        auto ast = par.parse();
        sema::SemAnalyzer sema;
        sema.analyze(ast);
        if (verbose) std::cerr << "[frontend] parse + sema ok" << std::endl;

        // === Phase 2: HIR 构建 ===
        hir::Builder hirBuilder;
        auto hirMod = hirBuilder.build(ast);
        if (verbose) std::cerr << "[hir] build ok" << std::endl;

        // === Phase 3: 优化（可选） ===
        if (optimize) {
            if (sixLayerDemo) {
                next_pipeline::runSixLayerDemo(hirMod, verbose);
                if (verbose) std::cerr << "[opt] -O1 six-layer demo optimization done" << std::endl;
            } else {
                PassManager pm;
                pm.runPipeline(hirMod);
                if (verbose) std::cerr << "[opt] -O1 optimization done" << std::endl;
            }
            if (phase4Trace) {
                std::cerr << phase4_trace::summary() << std::endl;
            }
        }

        // === Phase 4: 代码生成 ===
        codegen::CodeGen cg(optimize);
        if (std::getenv("PHASE4_DEBUG_MARKERS")) std::cerr << "[debug] before codegen\n";
        std::string asmOut = cg.generate(hirMod);
        if (std::getenv("PHASE4_DEBUG_MARKERS")) std::cerr << "[debug] after codegen\n";
        if (verbose) std::cerr << "[codegen] done" << std::endl;

        // === Phase 5: 窥孔优化 ===
        std::string peepholeOptimize(const std::string&);
        if (optimize) {
            if (std::getenv("PHASE4_DEBUG_MARKERS")) std::cerr << "[debug] before peephole\n";
            asmOut = peepholeOptimize(asmOut);
            if (std::getenv("PHASE4_DEBUG_MARKERS")) std::cerr << "[debug] after peephole\n";
        }

        // === Phase 6: 汇编发射 ===
        writeFile(outputFile, asmOut);
        if (verbose) std::cerr << "[output] written to " << outputFile << std::endl;

        return 0;
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
}

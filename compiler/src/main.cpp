#include <fstream>
#include <sstream>
#include <iostream>
#include <stdexcept>
#include "frontend/lexer.h"
#include "frontend/parser.h"
#include "frontend/sema.h"
#include "hir/hir_builder.h"
#include "lir/codegen.h"
#include "opt/pass_manager.h"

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

    for (int i = 1; i < argc; i++) {
        std::string arg = argv[i];
        if (arg == "-S") continue;
        if (arg == "-o") { if (i + 1 < argc) outputFile = argv[++i]; }
        else if (arg == "-O1") optimize = true;
        else inputFile = arg;
    }

    if (inputFile.empty() || outputFile.empty()) {
        std::cerr << "Usage: compiler -S -o output.s input.sy [-O1]" << std::endl;
        return 1;
    }

    try {
        std::string src = readFile(inputFile);
        lexer::Lexer lex(src);
        parser::Parser par(lex);
        auto ast = par.parse();
        sema::SemAnalyzer sema;
        sema.analyze(ast);
        hir::Builder hirBuilder;
        auto hirMod = hirBuilder.build(ast);
        if (optimize) {
            opt::PassManager pm;
            pm.runO1(hirMod);
        }
        codegen::CodeGen cg(optimize);
        std::string asmOut = cg.generate(hirMod);
        writeFile(outputFile, asmOut);
        return 0;
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
}

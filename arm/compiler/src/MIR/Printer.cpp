#include "MIR/Printer.h"
#include <unordered_map>
#include <unordered_set>
#include <string>

namespace sycc { namespace mir {

static std::unordered_map<Value*, int> gNum;
static int gCnt = 0;
static std::string name(Value* v) {
    if (!v) return "<nil>";
    if (auto* c = dynamic_cast<ConstInt*>(v)) return std::to_string(c->value());
    if (auto* c = dynamic_cast<ConstFloat*>(v)) return std::to_string(c->value());
    if (auto* c = dynamic_cast<ConstStringLit*>(v)) {
        std::string s = "str\""; s += c->str(); s += "\""; return s;
    }
    if (auto* g = dynamic_cast<GlobalVariable*>(v)) return "@" + g->name();
    if (auto* bb = dynamic_cast<BasicBlock*>(v)) return "%" + (bb->name().empty() ? std::to_string((uintptr_t)bb % 1000) : bb->name());
    if (auto* a = dynamic_cast<Argument*>(v)) return "%arg" + std::to_string(a->index());
    if (dynamic_cast<UndefValue*>(v)) return "undef";
    auto it = gNum.find(v);
    if (it == gNum.end()) { gNum[v] = gCnt++; it = gNum.find(v); }
    return "%" + std::to_string(it->second);
}

void printInst(Instruction& i, FILE* out) {
    fputs("  ", out);
    if (i.hasResult()) fprintf(out, "%s = ", name(&i).c_str());
    fprintf(out, "%s", opName(i.op()));
    if (i.hasResult()) fprintf(out, " : %s", i.type()->str().c_str());
    if (i.op() == Op::Call) {
        auto* c = static_cast<CallInst*>(&i);
        fprintf(out, " @%s", c->callee()->name().c_str());
    }
    for (unsigned k = 0; k < i.numOperands(); k++) {
        fprintf(out, " %s", name(i.operand(k)).c_str());
    }
    fputc('\n', out);
}
void printBlock(BasicBlock& bb, FILE* out) {
    fprintf(out, "%s:\n", name(&bb).c_str());
    for (auto* i = bb.first(); i; i = i->next()) printInst(*i, out);
}
void printFunction(Function& f, FILE* out) {
    gNum.clear(); gCnt = 0;
    fprintf(out, "func %s(", f.name().c_str());
    for (size_t i = 0; i < f.args().size(); i++) {
        if (i) fputs(", ", out);
        fprintf(out, "%%arg%zu: %s", i, f.args()[i]->type()->str().c_str());
    }
    fprintf(out, ") -> %s {\n", f.returnType()->str().c_str());
    std::unordered_set<BasicBlock*> reach;
    if (f.entry()) {
        std::vector<BasicBlock*> stk = {f.entry()};
        reach.insert(f.entry());
        while (!stk.empty()) {
            auto* bb = stk.back();
            stk.pop_back();
            for (auto* s : bb->successors()) if (reach.insert(s).second) stk.push_back(s);
        }
    }
    for (auto& bb : f.blocks()) {
        if (reach.count(bb.get())) printBlock(*bb, out);
    }
    fputs("}\n", out);
}
void printModule(Module& m, FILE* out) {
    for (auto& g : m.globals()) {
        if (g->isSymbolOnly()) continue;
        fprintf(out, "@%s : %s", g->name().c_str(), g->valueType()->str().c_str());
        if (g->isStringLiteral()) fprintf(out, " = \"%s\"", g->stringLit().c_str());
        fputc('\n', out);
    }
    for (auto& f : m.functions()) {
        if (f->isDeclaration()) continue;
        printFunction(*f, out);
        fputc('\n', out);
    }
}

} }

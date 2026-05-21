#pragma once
#include "ir/hir.h"
#include "ir/loop_ir.h"

namespace loop {

void setLoopView(hir::Function& func, const LoopFunctionView& view);
const LoopFunctionView* getLoopView(const hir::Function& func);
void clearLoopView(const hir::Function& func);

} // namespace loop

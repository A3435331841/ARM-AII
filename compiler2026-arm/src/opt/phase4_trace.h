#pragma once

#include <string>

namespace phase4_trace {

void setEnabled(bool enabled);
bool enabled();
void reset();
void noteFixedTripFillHit();
void noteZeroFillMemZeroHit();
void noteRmwPromotionHit();
void noteSynthConstHit();
void noteLoopFusionHit();
void noteReadonlyBasePromotionHit();
void noteNarrowLICMHit();
void noteHelperInlineHit();
void noteAddressRecurrenceHit();
std::string summary();

} // namespace phase4_trace

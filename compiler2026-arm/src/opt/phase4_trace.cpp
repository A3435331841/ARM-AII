#include "opt/phase4_trace.h"

#include <sstream>

namespace phase4_trace {

namespace {

bool g_enabled = false;
int g_fixed_trip_fill_hits = 0;
int g_zero_fill_memzero_hits = 0;
int g_rmw_promotion_hits = 0;
int g_synth_const_hits = 0;
int g_loop_fusion_hits = 0;
int g_readonly_base_promotion_hits = 0;
int g_narrow_licm_hits = 0;
int g_helper_inline_hits = 0;
int g_address_recurrence_hits = 0;

} // namespace

void setEnabled(bool enabled) {
    g_enabled = enabled;
}

bool enabled() {
    return g_enabled;
}

void reset() {
    g_fixed_trip_fill_hits = 0;
    g_zero_fill_memzero_hits = 0;
    g_rmw_promotion_hits = 0;
    g_synth_const_hits = 0;
    g_loop_fusion_hits = 0;
    g_readonly_base_promotion_hits = 0;
    g_narrow_licm_hits = 0;
    g_helper_inline_hits = 0;
    g_address_recurrence_hits = 0;
}

void noteFixedTripFillHit() {
    ++g_fixed_trip_fill_hits;
}

void noteZeroFillMemZeroHit() {
    ++g_zero_fill_memzero_hits;
}

void noteRmwPromotionHit() {
    ++g_rmw_promotion_hits;
}

void noteSynthConstHit() {
    ++g_synth_const_hits;
}

void noteLoopFusionHit() {
    ++g_loop_fusion_hits;
}

void noteReadonlyBasePromotionHit() {
    ++g_readonly_base_promotion_hits;
}

void noteNarrowLICMHit() {
    ++g_narrow_licm_hits;
}

void noteHelperInlineHit() {
    ++g_helper_inline_hits;
}

void noteAddressRecurrenceHit() {
    ++g_address_recurrence_hits;
}

std::string summary() {
    std::ostringstream out;
    out << "[phase4] fixed-trip-fill hits=" << g_fixed_trip_fill_hits << '\n'
        << "[phase4] zero-fill-memzero hits=" << g_zero_fill_memzero_hits << '\n'
        << "[phase4] rmw-promotion hits=" << g_rmw_promotion_hits << '\n'
        << "[phase4] synth-const hits=" << g_synth_const_hits << '\n'
        << "[phase4] loop-fusion hits=" << g_loop_fusion_hits << '\n'
        << "[phase4] readonly-base-promotion hits=" << g_readonly_base_promotion_hits << '\n'
        << "[phase4] narrow-licm hits=" << g_narrow_licm_hits << '\n'
        << "[phase4] helper-inline hits=" << g_helper_inline_hits << '\n'
        << "[phase4] address-recurrence hits=" << g_address_recurrence_hits;
    return out.str();
}

} // namespace phase4_trace

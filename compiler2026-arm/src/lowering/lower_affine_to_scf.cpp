#include "lowering/lower_affine_to_scf.h"

namespace lowering {

scf::SCFFunctionView lowerAffineToSCF(affine::AffineFunctionView& view) {
    scf::SCFFunctionView scfView;
    scfView.function = view.function;
    scfView.affine_view = &view;

    if (view.loop_view) {
        for (const auto& loop : view.loop_view->loops) {
            scf::SCFRegion region;
            region.entry = loop.header;
            region.exit = loop.exit;
            scfView.regions.push_back(region);
        }
    }

    return scfView;
}

} // namespace lowering

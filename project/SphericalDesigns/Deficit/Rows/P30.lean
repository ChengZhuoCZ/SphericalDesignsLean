import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P30
theorem four480 : Span streams 480 4 := span (by decide +kernel)
theorem four484 : Span streams 484 4 := span (by decide +kernel)
theorem four488 : Span streams 488 4 := span (by decide +kernel)
theorem four492 : Span streams 492 4 := span (by decide +kernel)
theorem good : Span streams 480 16 := (append (append four480 four484) (append four488 four492))
end P30
end
end SphericalDesigns.Construction.Deficit

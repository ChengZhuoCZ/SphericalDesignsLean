import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P05
theorem four80 : Span streams 80 4 := span (by decide +kernel)
theorem four84 : Span streams 84 4 := span (by decide +kernel)
theorem four88 : Span streams 88 4 := span (by decide +kernel)
theorem four92 : Span streams 92 4 := span (by decide +kernel)
theorem good : Span streams 80 16 := (append (append four80 four84) (append four88 four92))
end P05
end
end SphericalDesigns.Construction.Deficit

import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P12
theorem four192 : Span streams 192 4 := span (by decide +kernel)
theorem four196 : Span streams 196 4 := span (by decide +kernel)
theorem four200 : Span streams 200 4 := span (by decide +kernel)
theorem four204 : Span streams 204 4 := span (by decide +kernel)
theorem good : Span streams 192 16 := (append (append four192 four196) (append four200 four204))
end P12
end
end SphericalDesigns.Construction.Deficit

import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P00
theorem four0 : Span streams 0 4 := span (by decide +kernel)
theorem four4 : Span streams 4 4 := span (by decide +kernel)
theorem four8 : Span streams 8 4 := span (by decide +kernel)
theorem four12 : Span streams 12 4 := span (by decide +kernel)
theorem good : Span streams 0 16 := (append (append four0 four4) (append four8 four12))
end P00
end
end SphericalDesigns.Construction.Deficit

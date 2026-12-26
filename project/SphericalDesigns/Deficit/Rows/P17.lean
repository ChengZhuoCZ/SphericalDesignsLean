import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P17
theorem four272 : Span streams 272 4 := span (by decide +kernel)
theorem four276 : Span streams 276 4 := span (by decide +kernel)
theorem four280 : Span streams 280 4 := span (by decide +kernel)
theorem four284 : Span streams 284 4 := span (by decide +kernel)
theorem good : Span streams 272 16 := (append (append four272 four276) (append four280 four284))
end P17
end
end SphericalDesigns.Construction.Deficit

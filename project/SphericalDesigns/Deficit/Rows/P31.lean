import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P31
theorem four496 : Span streams 496 4 := span (by decide +kernel)
theorem four500 : Span streams 500 4 := span (by decide +kernel)
theorem four504 : Span streams 504 4 := span (by decide +kernel)
theorem four508 : Span streams 508 4 := span (by decide +kernel)
theorem good : Span streams 496 16 := (append (append four496 four500) (append four504 four508))
end P31
end
end SphericalDesigns.Construction.Deficit

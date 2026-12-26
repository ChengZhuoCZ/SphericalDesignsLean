import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P01
theorem four16 : Span streams 16 4 := span (by decide +kernel)
theorem four20 : Span streams 20 4 := span (by decide +kernel)
theorem four24 : Span streams 24 4 := span (by decide +kernel)
theorem four28 : Span streams 28 4 := span (by decide +kernel)
theorem good : Span streams 16 16 := (append (append four16 four20) (append four24 four28))
end P01
end
end SphericalDesigns.Construction.Deficit

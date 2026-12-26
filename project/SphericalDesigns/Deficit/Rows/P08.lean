import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P08
theorem four128 : Span streams 128 4 := span (by decide +kernel)
theorem four132 : Span streams 132 4 := span (by decide +kernel)
theorem four136 : Span streams 136 4 := span (by decide +kernel)
theorem four140 : Span streams 140 4 := span (by decide +kernel)
theorem good : Span streams 128 16 := (append (append four128 four132) (append four136 four140))
end P08
end
end SphericalDesigns.Construction.Deficit

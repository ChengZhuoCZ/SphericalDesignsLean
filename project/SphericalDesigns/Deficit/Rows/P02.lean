import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P02
theorem four32 : Span streams 32 4 := span (by decide +kernel)
theorem four36 : Span streams 36 4 := span (by decide +kernel)
theorem four40 : Span streams 40 4 := span (by decide +kernel)
theorem four44 : Span streams 44 4 := span (by decide +kernel)
theorem good : Span streams 32 16 := (append (append four32 four36) (append four40 four44))
end P02
end
end SphericalDesigns.Construction.Deficit

import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P23
theorem four368 : Span streams 368 4 := span (by decide +kernel)
theorem four372 : Span streams 372 4 := span (by decide +kernel)
theorem four376 : Span streams 376 4 := span (by decide +kernel)
theorem four380 : Span streams 380 4 := span (by decide +kernel)
theorem good : Span streams 368 16 := (append (append four368 four372) (append four376 four380))
end P23
end
end SphericalDesigns.Construction.Deficit

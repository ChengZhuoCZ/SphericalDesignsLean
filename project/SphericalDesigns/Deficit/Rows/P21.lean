import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P21
theorem four336 : Span streams 336 4 := span (by decide +kernel)
theorem four340 : Span streams 340 4 := span (by decide +kernel)
theorem four344 : Span streams 344 4 := span (by decide +kernel)
theorem four348 : Span streams 348 4 := span (by decide +kernel)
theorem good : Span streams 336 16 := (append (append four336 four340) (append four344 four348))
end P21
end
end SphericalDesigns.Construction.Deficit

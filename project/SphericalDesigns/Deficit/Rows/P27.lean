import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P27
theorem four432 : Span streams 432 4 := span (by decide +kernel)
theorem four436 : Span streams 436 4 := span (by decide +kernel)
theorem four440 : Span streams 440 4 := span (by decide +kernel)
theorem four444 : Span streams 444 4 := span (by decide +kernel)
theorem good : Span streams 432 16 := (append (append four432 four436) (append four440 four444))
end P27
end
end SphericalDesigns.Construction.Deficit

import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P24
theorem four384 : Span streams 384 4 := span (by decide +kernel)
theorem four388 : Span streams 388 4 := span (by decide +kernel)
theorem four392 : Span streams 392 4 := span (by decide +kernel)
theorem four396 : Span streams 396 4 := span (by decide +kernel)
theorem good : Span streams 384 16 := (append (append four384 four388) (append four392 four396))
end P24
end
end SphericalDesigns.Construction.Deficit

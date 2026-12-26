import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P15
theorem four240 : Span streams 240 4 := span (by decide +kernel)
theorem four244 : Span streams 244 4 := span (by decide +kernel)
theorem four248 : Span streams 248 4 := span (by decide +kernel)
theorem four252 : Span streams 252 4 := span (by decide +kernel)
theorem good : Span streams 240 16 := (append (append four240 four244) (append four248 four252))
end P15
end
end SphericalDesigns.Construction.Deficit

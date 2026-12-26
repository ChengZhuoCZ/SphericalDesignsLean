import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P19
theorem four304 : Span streams 304 4 := span (by decide +kernel)
theorem four308 : Span streams 308 4 := span (by decide +kernel)
theorem four312 : Span streams 312 4 := span (by decide +kernel)
theorem four316 : Span streams 316 4 := span (by decide +kernel)
theorem good : Span streams 304 16 := (append (append four304 four308) (append four312 four316))
end P19
end
end SphericalDesigns.Construction.Deficit

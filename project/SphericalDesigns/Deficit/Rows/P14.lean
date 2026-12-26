import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P14
theorem four224 : Span streams 224 4 := span (by decide +kernel)
theorem four228 : Span streams 228 4 := span (by decide +kernel)
theorem four232 : Span streams 232 4 := span (by decide +kernel)
theorem four236 : Span streams 236 4 := span (by decide +kernel)
theorem good : Span streams 224 16 := (append (append four224 four228) (append four232 four236))
end P14
end
end SphericalDesigns.Construction.Deficit

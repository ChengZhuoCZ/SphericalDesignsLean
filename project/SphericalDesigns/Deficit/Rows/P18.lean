import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P18
theorem four288 : Span streams 288 4 := span (by decide +kernel)
theorem four292 : Span streams 292 4 := span (by decide +kernel)
theorem four296 : Span streams 296 4 := span (by decide +kernel)
theorem four300 : Span streams 300 4 := span (by decide +kernel)
theorem good : Span streams 288 16 := (append (append four288 four292) (append four296 four300))
end P18
end
end SphericalDesigns.Construction.Deficit

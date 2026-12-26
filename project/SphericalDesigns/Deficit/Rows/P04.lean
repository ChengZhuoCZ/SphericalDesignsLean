import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P04
theorem four64 : Span streams 64 4 := span (by decide +kernel)
theorem four68 : Span streams 68 4 := span (by decide +kernel)
theorem four72 : Span streams 72 4 := span (by decide +kernel)
theorem four76 : Span streams 76 4 := span (by decide +kernel)
theorem good : Span streams 64 16 := (append (append four64 four68) (append four72 four76))
end P04
end
end SphericalDesigns.Construction.Deficit

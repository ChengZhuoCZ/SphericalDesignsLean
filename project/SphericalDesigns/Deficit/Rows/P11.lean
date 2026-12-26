import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P11
theorem four176 : Span streams 176 4 := span (by decide +kernel)
theorem four180 : Span streams 180 4 := span (by decide +kernel)
theorem four184 : Span streams 184 4 := span (by decide +kernel)
theorem four188 : Span streams 188 4 := span (by decide +kernel)
theorem good : Span streams 176 16 := (append (append four176 four180) (append four184 four188))
end P11
end
end SphericalDesigns.Construction.Deficit

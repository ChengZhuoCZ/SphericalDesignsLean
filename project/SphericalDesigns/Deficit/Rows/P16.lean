import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P16
theorem four256 : Span streams 256 4 := span (by decide +kernel)
theorem four260 : Span streams 260 4 := span (by decide +kernel)
theorem four264 : Span streams 264 4 := span (by decide +kernel)
theorem four268 : Span streams 268 4 := span (by decide +kernel)
theorem good : Span streams 256 16 := (append (append four256 four260) (append four264 four268))
end P16
end
end SphericalDesigns.Construction.Deficit

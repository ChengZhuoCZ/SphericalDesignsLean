import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P13
theorem four208 : Span streams 208 4 := span (by decide +kernel)
theorem four212 : Span streams 212 4 := span (by decide +kernel)
theorem four216 : Span streams 216 4 := span (by decide +kernel)
theorem four220 : Span streams 220 4 := span (by decide +kernel)
theorem good : Span streams 208 16 := (append (append four208 four212) (append four216 four220))
end P13
end
end SphericalDesigns.Construction.Deficit

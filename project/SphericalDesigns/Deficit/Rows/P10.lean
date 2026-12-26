import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P10
theorem four160 : Span streams 160 4 := span (by decide +kernel)
theorem four164 : Span streams 164 4 := span (by decide +kernel)
theorem four168 : Span streams 168 4 := span (by decide +kernel)
theorem four172 : Span streams 172 4 := span (by decide +kernel)
theorem good : Span streams 160 16 := (append (append four160 four164) (append four168 four172))
end P10
end
end SphericalDesigns.Construction.Deficit

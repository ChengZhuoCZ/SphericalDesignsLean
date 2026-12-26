import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P20
theorem four320 : Span streams 320 4 := span (by decide +kernel)
theorem four324 : Span streams 324 4 := span (by decide +kernel)
theorem four328 : Span streams 328 4 := span (by decide +kernel)
theorem four332 : Span streams 332 4 := span (by decide +kernel)
theorem good : Span streams 320 16 := (append (append four320 four324) (append four328 four332))
end P20
end
end SphericalDesigns.Construction.Deficit

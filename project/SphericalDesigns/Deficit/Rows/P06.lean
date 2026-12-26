import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P06
theorem four96 : Span streams 96 4 := span (by decide +kernel)
theorem four100 : Span streams 100 4 := span (by decide +kernel)
theorem four104 : Span streams 104 4 := span (by decide +kernel)
theorem four108 : Span streams 108 4 := span (by decide +kernel)
theorem good : Span streams 96 16 := (append (append four96 four100) (append four104 four108))
end P06
end
end SphericalDesigns.Construction.Deficit

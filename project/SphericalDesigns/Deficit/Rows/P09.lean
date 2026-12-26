import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P09
theorem four144 : Span streams 144 4 := span (by decide +kernel)
theorem four148 : Span streams 148 4 := span (by decide +kernel)
theorem four152 : Span streams 152 4 := span (by decide +kernel)
theorem four156 : Span streams 156 4 := span (by decide +kernel)
theorem good : Span streams 144 16 := (append (append four144 four148) (append four152 four156))
end P09
end
end SphericalDesigns.Construction.Deficit

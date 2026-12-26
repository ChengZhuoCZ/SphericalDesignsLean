import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P07
theorem four112 : Span streams 112 4 := span (by decide +kernel)
theorem four116 : Span streams 116 4 := span (by decide +kernel)
theorem four120 : Span streams 120 4 := span (by decide +kernel)
theorem four124 : Span streams 124 4 := span (by decide +kernel)
theorem good : Span streams 112 16 := (append (append four112 four116) (append four120 four124))
end P07
end
end SphericalDesigns.Construction.Deficit

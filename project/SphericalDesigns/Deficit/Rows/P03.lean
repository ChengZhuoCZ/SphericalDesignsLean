import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P03
theorem four48 : Span streams 48 4 := span (by decide +kernel)
theorem four52 : Span streams 52 4 := span (by decide +kernel)
theorem four56 : Span streams 56 4 := span (by decide +kernel)
theorem four60 : Span streams 60 4 := span (by decide +kernel)
theorem good : Span streams 48 16 := (append (append four48 four52) (append four56 four60))
end P03
end
end SphericalDesigns.Construction.Deficit

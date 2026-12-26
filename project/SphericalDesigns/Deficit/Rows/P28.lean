import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P28
theorem four448 : Span streams 448 4 := span (by decide +kernel)
theorem four452 : Span streams 452 4 := span (by decide +kernel)
theorem four456 : Span streams 456 4 := span (by decide +kernel)
theorem four460 : Span streams 460 4 := span (by decide +kernel)
theorem good : Span streams 448 16 := (append (append four448 four452) (append four456 four460))
end P28
end
end SphericalDesigns.Construction.Deficit

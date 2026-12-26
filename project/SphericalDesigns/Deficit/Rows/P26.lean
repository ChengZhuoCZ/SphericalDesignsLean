import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P26
theorem four416 : Span streams 416 4 := span (by decide +kernel)
theorem four420 : Span streams 420 4 := span (by decide +kernel)
theorem four424 : Span streams 424 4 := span (by decide +kernel)
theorem four428 : Span streams 428 4 := span (by decide +kernel)
theorem good : Span streams 416 16 := (append (append four416 four420) (append four424 four428))
end P26
end
end SphericalDesigns.Construction.Deficit

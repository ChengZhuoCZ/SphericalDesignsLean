import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P29
theorem four464 : Span streams 464 4 := span (by decide +kernel)
theorem four468 : Span streams 468 4 := span (by decide +kernel)
theorem four472 : Span streams 472 4 := span (by decide +kernel)
theorem four476 : Span streams 476 4 := span (by decide +kernel)
theorem good : Span streams 464 16 := (append (append four464 four468) (append four472 four476))
end P29
end
end SphericalDesigns.Construction.Deficit

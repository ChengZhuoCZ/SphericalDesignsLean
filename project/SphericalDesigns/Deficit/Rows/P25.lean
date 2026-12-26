import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P25
theorem four400 : Span streams 400 4 := span (by decide +kernel)
theorem four404 : Span streams 404 4 := span (by decide +kernel)
theorem four408 : Span streams 408 4 := span (by decide +kernel)
theorem four412 : Span streams 412 4 := span (by decide +kernel)
theorem good : Span streams 400 16 := (append (append four400 four404) (append four408 four412))
end P25
end
end SphericalDesigns.Construction.Deficit

import SphericalDesigns.Deficit.Streams

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace P22
theorem four352 : Span streams 352 4 := span (by decide +kernel)
theorem four356 : Span streams 356 4 := span (by decide +kernel)
theorem four360 : Span streams 360 4 := span (by decide +kernel)
theorem four364 : Span streams 364 4 := span (by decide +kernel)
theorem good : Span streams 352 16 := (append (append four352 four356) (append four360 four364))
end P22
end
end SphericalDesigns.Construction.Deficit

import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S17
theorem two136 : Range streams 136 2 := part (by decide +kernel)
theorem two138 : Range streams 138 2 := part (by decide +kernel)
theorem two140 : Range streams 140 2 := part (by decide +kernel)
theorem two142 : Range streams 142 2 := part (by decide +kernel)
theorem good : Range streams 136 8 := (append (append two136 two138) (append two140 two142))
end S17
end
end SphericalDesigns.Construction.Stencil

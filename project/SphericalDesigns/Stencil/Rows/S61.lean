import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S61
theorem two488 : Range streams 488 2 := part (by decide +kernel)
theorem two490 : Range streams 490 2 := part (by decide +kernel)
theorem two492 : Range streams 492 2 := part (by decide +kernel)
theorem two494 : Range streams 494 2 := part (by decide +kernel)
theorem good : Range streams 488 8 := (append (append two488 two490) (append two492 two494))
end S61
end
end SphericalDesigns.Construction.Stencil

import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S62
theorem two496 : Range streams 496 2 := part (by decide +kernel)
theorem two498 : Range streams 498 2 := part (by decide +kernel)
theorem two500 : Range streams 500 2 := part (by decide +kernel)
theorem two502 : Range streams 502 2 := part (by decide +kernel)
theorem good : Range streams 496 8 := (append (append two496 two498) (append two500 two502))
end S62
end
end SphericalDesigns.Construction.Stencil

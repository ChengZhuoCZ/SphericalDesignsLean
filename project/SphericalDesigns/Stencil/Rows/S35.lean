import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S35
theorem two280 : Range streams 280 2 := part (by decide +kernel)
theorem two282 : Range streams 282 2 := part (by decide +kernel)
theorem two284 : Range streams 284 2 := part (by decide +kernel)
theorem two286 : Range streams 286 2 := part (by decide +kernel)
theorem good : Range streams 280 8 := (append (append two280 two282) (append two284 two286))
end S35
end
end SphericalDesigns.Construction.Stencil

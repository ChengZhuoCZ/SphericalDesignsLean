import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S29
theorem two232 : Range streams 232 2 := part (by decide +kernel)
theorem two234 : Range streams 234 2 := part (by decide +kernel)
theorem two236 : Range streams 236 2 := part (by decide +kernel)
theorem two238 : Range streams 238 2 := part (by decide +kernel)
theorem good : Range streams 232 8 := (append (append two232 two234) (append two236 two238))
end S29
end
end SphericalDesigns.Construction.Stencil

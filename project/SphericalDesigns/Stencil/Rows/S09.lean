import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S09
theorem two72 : Range streams 72 2 := part (by decide +kernel)
theorem two74 : Range streams 74 2 := part (by decide +kernel)
theorem two76 : Range streams 76 2 := part (by decide +kernel)
theorem two78 : Range streams 78 2 := part (by decide +kernel)
theorem good : Range streams 72 8 := (append (append two72 two74) (append two76 two78))
end S09
end
end SphericalDesigns.Construction.Stencil

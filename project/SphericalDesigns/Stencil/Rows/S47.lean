import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S47
theorem two376 : Range streams 376 2 := part (by decide +kernel)
theorem two378 : Range streams 378 2 := part (by decide +kernel)
theorem two380 : Range streams 380 2 := part (by decide +kernel)
theorem two382 : Range streams 382 2 := part (by decide +kernel)
theorem good : Range streams 376 8 := (append (append two376 two378) (append two380 two382))
end S47
end
end SphericalDesigns.Construction.Stencil

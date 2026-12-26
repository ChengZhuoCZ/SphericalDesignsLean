import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S57
theorem two456 : Range streams 456 2 := part (by decide +kernel)
theorem two458 : Range streams 458 2 := part (by decide +kernel)
theorem two460 : Range streams 460 2 := part (by decide +kernel)
theorem two462 : Range streams 462 2 := part (by decide +kernel)
theorem good : Range streams 456 8 := (append (append two456 two458) (append two460 two462))
end S57
end
end SphericalDesigns.Construction.Stencil

import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S44
theorem two352 : Range streams 352 2 := part (by decide +kernel)
theorem two354 : Range streams 354 2 := part (by decide +kernel)
theorem two356 : Range streams 356 2 := part (by decide +kernel)
theorem two358 : Range streams 358 2 := part (by decide +kernel)
theorem good : Range streams 352 8 := (append (append two352 two354) (append two356 two358))
end S44
end
end SphericalDesigns.Construction.Stencil

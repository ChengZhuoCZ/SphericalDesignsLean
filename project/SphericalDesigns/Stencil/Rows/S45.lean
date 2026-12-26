import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S45
theorem two360 : Range streams 360 2 := part (by decide +kernel)
theorem two362 : Range streams 362 2 := part (by decide +kernel)
theorem two364 : Range streams 364 2 := part (by decide +kernel)
theorem two366 : Range streams 366 2 := part (by decide +kernel)
theorem good : Range streams 360 8 := (append (append two360 two362) (append two364 two366))
end S45
end
end SphericalDesigns.Construction.Stencil

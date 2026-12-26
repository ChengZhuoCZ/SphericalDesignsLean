import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S48
theorem two384 : Range streams 384 2 := part (by decide +kernel)
theorem two386 : Range streams 386 2 := part (by decide +kernel)
theorem two388 : Range streams 388 2 := part (by decide +kernel)
theorem two390 : Range streams 390 2 := part (by decide +kernel)
theorem good : Range streams 384 8 := (append (append two384 two386) (append two388 two390))
end S48
end
end SphericalDesigns.Construction.Stencil

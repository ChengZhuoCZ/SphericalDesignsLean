import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S42
theorem two336 : Range streams 336 2 := part (by decide +kernel)
theorem two338 : Range streams 338 2 := part (by decide +kernel)
theorem two340 : Range streams 340 2 := part (by decide +kernel)
theorem two342 : Range streams 342 2 := part (by decide +kernel)
theorem good : Range streams 336 8 := (append (append two336 two338) (append two340 two342))
end S42
end
end SphericalDesigns.Construction.Stencil

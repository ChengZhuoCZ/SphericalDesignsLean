import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S56
theorem two448 : Range streams 448 2 := part (by decide +kernel)
theorem two450 : Range streams 450 2 := part (by decide +kernel)
theorem two452 : Range streams 452 2 := part (by decide +kernel)
theorem two454 : Range streams 454 2 := part (by decide +kernel)
theorem good : Range streams 448 8 := (append (append two448 two450) (append two452 two454))
end S56
end
end SphericalDesigns.Construction.Stencil

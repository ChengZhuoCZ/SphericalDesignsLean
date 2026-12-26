import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S60
theorem two480 : Range streams 480 2 := part (by decide +kernel)
theorem two482 : Range streams 482 2 := part (by decide +kernel)
theorem two484 : Range streams 484 2 := part (by decide +kernel)
theorem two486 : Range streams 486 2 := part (by decide +kernel)
theorem good : Range streams 480 8 := (append (append two480 two482) (append two484 two486))
end S60
end
end SphericalDesigns.Construction.Stencil

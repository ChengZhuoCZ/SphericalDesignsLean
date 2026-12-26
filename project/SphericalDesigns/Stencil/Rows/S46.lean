import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S46
theorem two368 : Range streams 368 2 := part (by decide +kernel)
theorem two370 : Range streams 370 2 := part (by decide +kernel)
theorem two372 : Range streams 372 2 := part (by decide +kernel)
theorem two374 : Range streams 374 2 := part (by decide +kernel)
theorem good : Range streams 368 8 := (append (append two368 two370) (append two372 two374))
end S46
end
end SphericalDesigns.Construction.Stencil

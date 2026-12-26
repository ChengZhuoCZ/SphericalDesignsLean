import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S40
theorem two320 : Range streams 320 2 := part (by decide +kernel)
theorem two322 : Range streams 322 2 := part (by decide +kernel)
theorem two324 : Range streams 324 2 := part (by decide +kernel)
theorem two326 : Range streams 326 2 := part (by decide +kernel)
theorem good : Range streams 320 8 := (append (append two320 two322) (append two324 two326))
end S40
end
end SphericalDesigns.Construction.Stencil

import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S53
theorem two424 : Range streams 424 2 := part (by decide +kernel)
theorem two426 : Range streams 426 2 := part (by decide +kernel)
theorem two428 : Range streams 428 2 := part (by decide +kernel)
theorem two430 : Range streams 430 2 := part (by decide +kernel)
theorem good : Range streams 424 8 := (append (append two424 two426) (append two428 two430))
end S53
end
end SphericalDesigns.Construction.Stencil

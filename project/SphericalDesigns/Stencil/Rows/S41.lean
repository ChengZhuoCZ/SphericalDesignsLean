import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S41
theorem two328 : Range streams 328 2 := part (by decide +kernel)
theorem two330 : Range streams 330 2 := part (by decide +kernel)
theorem two332 : Range streams 332 2 := part (by decide +kernel)
theorem two334 : Range streams 334 2 := part (by decide +kernel)
theorem good : Range streams 328 8 := (append (append two328 two330) (append two332 two334))
end S41
end
end SphericalDesigns.Construction.Stencil

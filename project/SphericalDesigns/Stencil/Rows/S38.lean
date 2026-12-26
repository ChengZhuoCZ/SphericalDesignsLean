import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S38
theorem two304 : Range streams 304 2 := part (by decide +kernel)
theorem two306 : Range streams 306 2 := part (by decide +kernel)
theorem two308 : Range streams 308 2 := part (by decide +kernel)
theorem two310 : Range streams 310 2 := part (by decide +kernel)
theorem good : Range streams 304 8 := (append (append two304 two306) (append two308 two310))
end S38
end
end SphericalDesigns.Construction.Stencil

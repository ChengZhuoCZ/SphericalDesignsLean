import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S36
theorem two288 : Range streams 288 2 := part (by decide +kernel)
theorem two290 : Range streams 290 2 := part (by decide +kernel)
theorem two292 : Range streams 292 2 := part (by decide +kernel)
theorem two294 : Range streams 294 2 := part (by decide +kernel)
theorem good : Range streams 288 8 := (append (append two288 two290) (append two292 two294))
end S36
end
end SphericalDesigns.Construction.Stencil

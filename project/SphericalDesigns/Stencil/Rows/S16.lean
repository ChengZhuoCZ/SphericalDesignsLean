import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S16
theorem two128 : Range streams 128 2 := part (by decide +kernel)
theorem two130 : Range streams 130 2 := part (by decide +kernel)
theorem two132 : Range streams 132 2 := part (by decide +kernel)
theorem two134 : Range streams 134 2 := part (by decide +kernel)
theorem good : Range streams 128 8 := (append (append two128 two130) (append two132 two134))
end S16
end
end SphericalDesigns.Construction.Stencil

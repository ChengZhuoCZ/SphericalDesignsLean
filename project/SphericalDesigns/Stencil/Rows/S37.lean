import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S37
theorem two296 : Range streams 296 2 := part (by decide +kernel)
theorem two298 : Range streams 298 2 := part (by decide +kernel)
theorem two300 : Range streams 300 2 := part (by decide +kernel)
theorem two302 : Range streams 302 2 := part (by decide +kernel)
theorem good : Range streams 296 8 := (append (append two296 two298) (append two300 two302))
end S37
end
end SphericalDesigns.Construction.Stencil

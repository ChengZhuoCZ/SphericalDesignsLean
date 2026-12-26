import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S33
theorem two264 : Range streams 264 2 := part (by decide +kernel)
theorem two266 : Range streams 266 2 := part (by decide +kernel)
theorem two268 : Range streams 268 2 := part (by decide +kernel)
theorem two270 : Range streams 270 2 := part (by decide +kernel)
theorem good : Range streams 264 8 := (append (append two264 two266) (append two268 two270))
end S33
end
end SphericalDesigns.Construction.Stencil

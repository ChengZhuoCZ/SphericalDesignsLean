import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S25
theorem two200 : Range streams 200 2 := part (by decide +kernel)
theorem two202 : Range streams 202 2 := part (by decide +kernel)
theorem two204 : Range streams 204 2 := part (by decide +kernel)
theorem two206 : Range streams 206 2 := part (by decide +kernel)
theorem good : Range streams 200 8 := (append (append two200 two202) (append two204 two206))
end S25
end
end SphericalDesigns.Construction.Stencil

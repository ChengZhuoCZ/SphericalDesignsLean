import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S26
theorem two208 : Range streams 208 2 := part (by decide +kernel)
theorem two210 : Range streams 210 2 := part (by decide +kernel)
theorem two212 : Range streams 212 2 := part (by decide +kernel)
theorem two214 : Range streams 214 2 := part (by decide +kernel)
theorem good : Range streams 208 8 := (append (append two208 two210) (append two212 two214))
end S26
end
end SphericalDesigns.Construction.Stencil

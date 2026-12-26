import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S19
theorem two152 : Range streams 152 2 := part (by decide +kernel)
theorem two154 : Range streams 154 2 := part (by decide +kernel)
theorem two156 : Range streams 156 2 := part (by decide +kernel)
theorem two158 : Range streams 158 2 := part (by decide +kernel)
theorem good : Range streams 152 8 := (append (append two152 two154) (append two156 two158))
end S19
end
end SphericalDesigns.Construction.Stencil

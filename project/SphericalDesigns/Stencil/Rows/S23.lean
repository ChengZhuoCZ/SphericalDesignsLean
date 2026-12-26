import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S23
theorem two184 : Range streams 184 2 := part (by decide +kernel)
theorem two186 : Range streams 186 2 := part (by decide +kernel)
theorem two188 : Range streams 188 2 := part (by decide +kernel)
theorem two190 : Range streams 190 2 := part (by decide +kernel)
theorem good : Range streams 184 8 := (append (append two184 two186) (append two188 two190))
end S23
end
end SphericalDesigns.Construction.Stencil

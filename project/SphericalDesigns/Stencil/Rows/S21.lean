import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S21
theorem two168 : Range streams 168 2 := part (by decide +kernel)
theorem two170 : Range streams 170 2 := part (by decide +kernel)
theorem two172 : Range streams 172 2 := part (by decide +kernel)
theorem two174 : Range streams 174 2 := part (by decide +kernel)
theorem good : Range streams 168 8 := (append (append two168 two170) (append two172 two174))
end S21
end
end SphericalDesigns.Construction.Stencil

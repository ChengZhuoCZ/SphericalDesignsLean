import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S24
theorem two192 : Range streams 192 2 := part (by decide +kernel)
theorem two194 : Range streams 194 2 := part (by decide +kernel)
theorem two196 : Range streams 196 2 := part (by decide +kernel)
theorem two198 : Range streams 198 2 := part (by decide +kernel)
theorem good : Range streams 192 8 := (append (append two192 two194) (append two196 two198))
end S24
end
end SphericalDesigns.Construction.Stencil

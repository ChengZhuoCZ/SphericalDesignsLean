import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S04
theorem two32 : Range streams 32 2 := part (by decide +kernel)
theorem two34 : Range streams 34 2 := part (by decide +kernel)
theorem two36 : Range streams 36 2 := part (by decide +kernel)
theorem two38 : Range streams 38 2 := part (by decide +kernel)
theorem good : Range streams 32 8 := (append (append two32 two34) (append two36 two38))
end S04
end
end SphericalDesigns.Construction.Stencil

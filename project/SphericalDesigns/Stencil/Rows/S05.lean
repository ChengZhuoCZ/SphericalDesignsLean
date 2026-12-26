import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S05
theorem two40 : Range streams 40 2 := part (by decide +kernel)
theorem two42 : Range streams 42 2 := part (by decide +kernel)
theorem two44 : Range streams 44 2 := part (by decide +kernel)
theorem two46 : Range streams 46 2 := part (by decide +kernel)
theorem good : Range streams 40 8 := (append (append two40 two42) (append two44 two46))
end S05
end
end SphericalDesigns.Construction.Stencil

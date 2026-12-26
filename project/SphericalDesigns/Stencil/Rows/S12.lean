import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S12
theorem two96 : Range streams 96 2 := part (by decide +kernel)
theorem two98 : Range streams 98 2 := part (by decide +kernel)
theorem two100 : Range streams 100 2 := part (by decide +kernel)
theorem two102 : Range streams 102 2 := part (by decide +kernel)
theorem good : Range streams 96 8 := (append (append two96 two98) (append two100 two102))
end S12
end
end SphericalDesigns.Construction.Stencil

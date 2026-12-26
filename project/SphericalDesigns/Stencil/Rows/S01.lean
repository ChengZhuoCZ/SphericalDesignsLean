import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S01
theorem two8 : Range streams 8 2 := part (by decide +kernel)
theorem two10 : Range streams 10 2 := part (by decide +kernel)
theorem two12 : Range streams 12 2 := part (by decide +kernel)
theorem two14 : Range streams 14 2 := part (by decide +kernel)
theorem good : Range streams 8 8 := (append (append two8 two10) (append two12 two14))
end S01
end
end SphericalDesigns.Construction.Stencil

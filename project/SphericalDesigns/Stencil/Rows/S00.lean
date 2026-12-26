import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S00
theorem two0 : Range streams 0 2 := part (by decide +kernel)
theorem two2 : Range streams 2 2 := part (by decide +kernel)
theorem two4 : Range streams 4 2 := part (by decide +kernel)
theorem two6 : Range streams 6 2 := part (by decide +kernel)
theorem good : Range streams 0 8 := (append (append two0 two2) (append two4 two6))
end S00
end
end SphericalDesigns.Construction.Stencil

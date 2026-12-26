import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S15
theorem two120 : Range streams 120 2 := part (by decide +kernel)
theorem two122 : Range streams 122 2 := part (by decide +kernel)
theorem two124 : Range streams 124 2 := part (by decide +kernel)
theorem two126 : Range streams 126 2 := part (by decide +kernel)
theorem good : Range streams 120 8 := (append (append two120 two122) (append two124 two126))
end S15
end
end SphericalDesigns.Construction.Stencil

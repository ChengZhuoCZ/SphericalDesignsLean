import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S14
theorem two112 : Range streams 112 2 := part (by decide +kernel)
theorem two114 : Range streams 114 2 := part (by decide +kernel)
theorem two116 : Range streams 116 2 := part (by decide +kernel)
theorem two118 : Range streams 118 2 := part (by decide +kernel)
theorem good : Range streams 112 8 := (append (append two112 two114) (append two116 two118))
end S14
end
end SphericalDesigns.Construction.Stencil

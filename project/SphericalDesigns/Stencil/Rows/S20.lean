import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S20
theorem two160 : Range streams 160 2 := part (by decide +kernel)
theorem two162 : Range streams 162 2 := part (by decide +kernel)
theorem two164 : Range streams 164 2 := part (by decide +kernel)
theorem two166 : Range streams 166 2 := part (by decide +kernel)
theorem good : Range streams 160 8 := (append (append two160 two162) (append two164 two166))
end S20
end
end SphericalDesigns.Construction.Stencil

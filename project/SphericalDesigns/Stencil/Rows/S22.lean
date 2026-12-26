import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S22
theorem two176 : Range streams 176 2 := part (by decide +kernel)
theorem two178 : Range streams 178 2 := part (by decide +kernel)
theorem two180 : Range streams 180 2 := part (by decide +kernel)
theorem two182 : Range streams 182 2 := part (by decide +kernel)
theorem good : Range streams 176 8 := (append (append two176 two178) (append two180 two182))
end S22
end
end SphericalDesigns.Construction.Stencil

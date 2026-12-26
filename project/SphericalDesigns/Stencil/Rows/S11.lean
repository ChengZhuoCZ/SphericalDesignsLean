import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S11
theorem two88 : Range streams 88 2 := part (by decide +kernel)
theorem two90 : Range streams 90 2 := part (by decide +kernel)
theorem two92 : Range streams 92 2 := part (by decide +kernel)
theorem two94 : Range streams 94 2 := part (by decide +kernel)
theorem good : Range streams 88 8 := (append (append two88 two90) (append two92 two94))
end S11
end
end SphericalDesigns.Construction.Stencil

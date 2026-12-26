import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S34
theorem two272 : Range streams 272 2 := part (by decide +kernel)
theorem two274 : Range streams 274 2 := part (by decide +kernel)
theorem two276 : Range streams 276 2 := part (by decide +kernel)
theorem two278 : Range streams 278 2 := part (by decide +kernel)
theorem good : Range streams 272 8 := (append (append two272 two274) (append two276 two278))
end S34
end
end SphericalDesigns.Construction.Stencil

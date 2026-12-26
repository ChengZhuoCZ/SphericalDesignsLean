import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S06
theorem two48 : Range streams 48 2 := part (by decide +kernel)
theorem two50 : Range streams 50 2 := part (by decide +kernel)
theorem two52 : Range streams 52 2 := part (by decide +kernel)
theorem two54 : Range streams 54 2 := part (by decide +kernel)
theorem good : Range streams 48 8 := (append (append two48 two50) (append two52 two54))
end S06
end
end SphericalDesigns.Construction.Stencil

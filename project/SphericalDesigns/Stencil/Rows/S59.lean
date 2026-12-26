import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S59
theorem two472 : Range streams 472 2 := part (by decide +kernel)
theorem two474 : Range streams 474 2 := part (by decide +kernel)
theorem two476 : Range streams 476 2 := part (by decide +kernel)
theorem two478 : Range streams 478 2 := part (by decide +kernel)
theorem good : Range streams 472 8 := (append (append two472 two474) (append two476 two478))
end S59
end
end SphericalDesigns.Construction.Stencil

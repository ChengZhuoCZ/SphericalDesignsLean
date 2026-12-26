import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S58
theorem two464 : Range streams 464 2 := part (by decide +kernel)
theorem two466 : Range streams 466 2 := part (by decide +kernel)
theorem two468 : Range streams 468 2 := part (by decide +kernel)
theorem two470 : Range streams 470 2 := part (by decide +kernel)
theorem good : Range streams 464 8 := (append (append two464 two466) (append two468 two470))
end S58
end
end SphericalDesigns.Construction.Stencil

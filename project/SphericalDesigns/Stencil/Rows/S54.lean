import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S54
theorem two432 : Range streams 432 2 := part (by decide +kernel)
theorem two434 : Range streams 434 2 := part (by decide +kernel)
theorem two436 : Range streams 436 2 := part (by decide +kernel)
theorem two438 : Range streams 438 2 := part (by decide +kernel)
theorem good : Range streams 432 8 := (append (append two432 two434) (append two436 two438))
end S54
end
end SphericalDesigns.Construction.Stencil

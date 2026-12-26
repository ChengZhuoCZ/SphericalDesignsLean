import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S63
theorem two504 : Range streams 504 2 := part (by decide +kernel)
theorem two506 : Range streams 506 2 := part (by decide +kernel)
theorem two508 : Range streams 508 2 := part (by decide +kernel)
theorem two510 : Range streams 510 2 := part (by decide +kernel)
theorem good : Range streams 504 8 := (append (append two504 two506) (append two508 two510))
end S63
end
end SphericalDesigns.Construction.Stencil

import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S27
theorem two216 : Range streams 216 2 := part (by decide +kernel)
theorem two218 : Range streams 218 2 := part (by decide +kernel)
theorem two220 : Range streams 220 2 := part (by decide +kernel)
theorem two222 : Range streams 222 2 := part (by decide +kernel)
theorem good : Range streams 216 8 := (append (append two216 two218) (append two220 two222))
end S27
end
end SphericalDesigns.Construction.Stencil

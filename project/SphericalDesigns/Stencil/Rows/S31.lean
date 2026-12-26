import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S31
theorem two248 : Range streams 248 2 := part (by decide +kernel)
theorem two250 : Range streams 250 2 := part (by decide +kernel)
theorem two252 : Range streams 252 2 := part (by decide +kernel)
theorem two254 : Range streams 254 2 := part (by decide +kernel)
theorem good : Range streams 248 8 := (append (append two248 two250) (append two252 two254))
end S31
end
end SphericalDesigns.Construction.Stencil

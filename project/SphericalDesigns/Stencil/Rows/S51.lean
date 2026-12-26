import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S51
theorem two408 : Range streams 408 2 := part (by decide +kernel)
theorem two410 : Range streams 410 2 := part (by decide +kernel)
theorem two412 : Range streams 412 2 := part (by decide +kernel)
theorem two414 : Range streams 414 2 := part (by decide +kernel)
theorem good : Range streams 408 8 := (append (append two408 two410) (append two412 two414))
end S51
end
end SphericalDesigns.Construction.Stencil

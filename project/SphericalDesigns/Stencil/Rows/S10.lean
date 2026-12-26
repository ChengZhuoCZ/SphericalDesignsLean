import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S10
theorem two80 : Range streams 80 2 := part (by decide +kernel)
theorem two82 : Range streams 82 2 := part (by decide +kernel)
theorem two84 : Range streams 84 2 := part (by decide +kernel)
theorem two86 : Range streams 86 2 := part (by decide +kernel)
theorem good : Range streams 80 8 := (append (append two80 two82) (append two84 two86))
end S10
end
end SphericalDesigns.Construction.Stencil

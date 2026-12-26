import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S02
theorem two16 : Range streams 16 2 := part (by decide +kernel)
theorem two18 : Range streams 18 2 := part (by decide +kernel)
theorem two20 : Range streams 20 2 := part (by decide +kernel)
theorem two22 : Range streams 22 2 := part (by decide +kernel)
theorem good : Range streams 16 8 := (append (append two16 two18) (append two20 two22))
end S02
end
end SphericalDesigns.Construction.Stencil

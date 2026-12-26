import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S03
theorem two24 : Range streams 24 2 := part (by decide +kernel)
theorem two26 : Range streams 26 2 := part (by decide +kernel)
theorem two28 : Range streams 28 2 := part (by decide +kernel)
theorem two30 : Range streams 30 2 := part (by decide +kernel)
theorem good : Range streams 24 8 := (append (append two24 two26) (append two28 two30))
end S03
end
end SphericalDesigns.Construction.Stencil

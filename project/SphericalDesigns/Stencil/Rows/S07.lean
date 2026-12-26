import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S07
theorem two56 : Range streams 56 2 := part (by decide +kernel)
theorem two58 : Range streams 58 2 := part (by decide +kernel)
theorem two60 : Range streams 60 2 := part (by decide +kernel)
theorem two62 : Range streams 62 2 := part (by decide +kernel)
theorem good : Range streams 56 8 := (append (append two56 two58) (append two60 two62))
end S07
end
end SphericalDesigns.Construction.Stencil

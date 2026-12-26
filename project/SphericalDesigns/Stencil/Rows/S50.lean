import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S50
theorem two400 : Range streams 400 2 := part (by decide +kernel)
theorem two402 : Range streams 402 2 := part (by decide +kernel)
theorem two404 : Range streams 404 2 := part (by decide +kernel)
theorem two406 : Range streams 406 2 := part (by decide +kernel)
theorem good : Range streams 400 8 := (append (append two400 two402) (append two404 two406))
end S50
end
end SphericalDesigns.Construction.Stencil

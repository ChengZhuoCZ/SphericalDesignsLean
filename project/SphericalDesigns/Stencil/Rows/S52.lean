import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S52
theorem two416 : Range streams 416 2 := part (by decide +kernel)
theorem two418 : Range streams 418 2 := part (by decide +kernel)
theorem two420 : Range streams 420 2 := part (by decide +kernel)
theorem two422 : Range streams 422 2 := part (by decide +kernel)
theorem good : Range streams 416 8 := (append (append two416 two418) (append two420 two422))
end S52
end
end SphericalDesigns.Construction.Stencil

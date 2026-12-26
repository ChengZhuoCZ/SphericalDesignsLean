import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S49
theorem two392 : Range streams 392 2 := part (by decide +kernel)
theorem two394 : Range streams 394 2 := part (by decide +kernel)
theorem two396 : Range streams 396 2 := part (by decide +kernel)
theorem two398 : Range streams 398 2 := part (by decide +kernel)
theorem good : Range streams 392 8 := (append (append two392 two394) (append two396 two398))
end S49
end
end SphericalDesigns.Construction.Stencil

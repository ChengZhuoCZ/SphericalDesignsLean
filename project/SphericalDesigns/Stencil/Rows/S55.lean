import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S55
theorem two440 : Range streams 440 2 := part (by decide +kernel)
theorem two442 : Range streams 442 2 := part (by decide +kernel)
theorem two444 : Range streams 444 2 := part (by decide +kernel)
theorem two446 : Range streams 446 2 := part (by decide +kernel)
theorem good : Range streams 440 8 := (append (append two440 two442) (append two444 two446))
end S55
end
end SphericalDesigns.Construction.Stencil

import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S39
theorem two312 : Range streams 312 2 := part (by decide +kernel)
theorem two314 : Range streams 314 2 := part (by decide +kernel)
theorem two316 : Range streams 316 2 := part (by decide +kernel)
theorem two318 : Range streams 318 2 := part (by decide +kernel)
theorem good : Range streams 312 8 := (append (append two312 two314) (append two316 two318))
end S39
end
end SphericalDesigns.Construction.Stencil

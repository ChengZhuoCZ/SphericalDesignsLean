import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S08
theorem two64 : Range streams 64 2 := part (by decide +kernel)
theorem two66 : Range streams 66 2 := part (by decide +kernel)
theorem two68 : Range streams 68 2 := part (by decide +kernel)
theorem two70 : Range streams 70 2 := part (by decide +kernel)
theorem good : Range streams 64 8 := (append (append two64 two66) (append two68 two70))
end S08
end
end SphericalDesigns.Construction.Stencil

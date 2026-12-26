import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S30
theorem two240 : Range streams 240 2 := part (by decide +kernel)
theorem two242 : Range streams 242 2 := part (by decide +kernel)
theorem two244 : Range streams 244 2 := part (by decide +kernel)
theorem two246 : Range streams 246 2 := part (by decide +kernel)
theorem good : Range streams 240 8 := (append (append two240 two242) (append two244 two246))
end S30
end
end SphericalDesigns.Construction.Stencil

import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S43
theorem two344 : Range streams 344 2 := part (by decide +kernel)
theorem two346 : Range streams 346 2 := part (by decide +kernel)
theorem two348 : Range streams 348 2 := part (by decide +kernel)
theorem two350 : Range streams 350 2 := part (by decide +kernel)
theorem good : Range streams 344 8 := (append (append two344 two346) (append two348 two350))
end S43
end
end SphericalDesigns.Construction.Stencil

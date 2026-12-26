import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S13
theorem two104 : Range streams 104 2 := part (by decide +kernel)
theorem two106 : Range streams 106 2 := part (by decide +kernel)
theorem two108 : Range streams 108 2 := part (by decide +kernel)
theorem two110 : Range streams 110 2 := part (by decide +kernel)
theorem good : Range streams 104 8 := (append (append two104 two106) (append two108 two110))
end S13
end
end SphericalDesigns.Construction.Stencil

import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S18
theorem two144 : Range streams 144 2 := part (by decide +kernel)
theorem two146 : Range streams 146 2 := part (by decide +kernel)
theorem two148 : Range streams 148 2 := part (by decide +kernel)
theorem two150 : Range streams 150 2 := part (by decide +kernel)
theorem good : Range streams 144 8 := (append (append two144 two146) (append two148 two150))
end S18
end
end SphericalDesigns.Construction.Stencil

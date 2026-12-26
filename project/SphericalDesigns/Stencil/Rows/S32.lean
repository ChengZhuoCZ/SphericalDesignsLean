import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S32
theorem two256 : Range streams 256 2 := part (by decide +kernel)
theorem two258 : Range streams 258 2 := part (by decide +kernel)
theorem two260 : Range streams 260 2 := part (by decide +kernel)
theorem two262 : Range streams 262 2 := part (by decide +kernel)
theorem good : Range streams 256 8 := (append (append two256 two258) (append two260 two262))
end S32
end
end SphericalDesigns.Construction.Stencil

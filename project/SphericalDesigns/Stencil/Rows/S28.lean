import SphericalDesigns.Stencil.Streams

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace S28
theorem two224 : Range streams 224 2 := part (by decide +kernel)
theorem two226 : Range streams 226 2 := part (by decide +kernel)
theorem two228 : Range streams 228 2 := part (by decide +kernel)
theorem two230 : Range streams 230 2 := part (by decide +kernel)
theorem good : Range streams 224 8 := (append (append two224 two226) (append two228 two230))
end S28
end
end SphericalDesigns.Construction.Stencil

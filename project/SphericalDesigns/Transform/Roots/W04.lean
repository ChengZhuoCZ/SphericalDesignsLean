import SphericalDesigns.Transform.Weights

namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace W04
theorem good : Part 64 16 := part (by decide +kernel)
end W04
end
end SphericalDesigns.Construction.Transform

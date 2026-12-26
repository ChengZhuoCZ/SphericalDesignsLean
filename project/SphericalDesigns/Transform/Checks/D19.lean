import SphericalDesigns.Transform.Tables

namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace D19
theorem good : ∀ q s, Reduced (broad q s) (Deficit.streams q s) := by decide +kernel
end D19
end
end SphericalDesigns.Construction.Transform

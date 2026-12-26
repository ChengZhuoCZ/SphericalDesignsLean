import SphericalDesigns.Transform.Tables

namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace D00
theorem good : ∀ s, ∀ r : Fin 4, Reduced (flat .mass s r.val) (Stencil.streams .mass s r.val) := by decide +kernel
end D00
end
end SphericalDesigns.Construction.Transform

import SphericalDesigns.Transform.Tables

namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace D09
theorem good : ∀ s, ∀ r : Fin 4, Reduced (flat (.power 8) s r.val) (Stencil.streams (.power 8) s r.val) := by decide +kernel
end D09
end
end SphericalDesigns.Construction.Transform

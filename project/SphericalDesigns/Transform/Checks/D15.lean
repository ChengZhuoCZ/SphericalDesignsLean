import SphericalDesigns.Transform.Tables

namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace D15
theorem good : ∀ s, ∀ r : Fin 4, Reduced (flat (.power 14) s r.val) (Stencil.streams (.power 14) s r.val) := by decide +kernel
end D15
end
end SphericalDesigns.Construction.Transform

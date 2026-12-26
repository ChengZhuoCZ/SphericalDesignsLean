import SphericalDesigns.Transform.Tables

namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace D17
theorem good : ∀ s, ∀ r : Fin 4, Reduced (flat (.exterior true) s r.val) (Stencil.streams (.exterior true) s r.val) := by decide +kernel
end D17
end
end SphericalDesigns.Construction.Transform

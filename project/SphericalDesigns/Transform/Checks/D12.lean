import SphericalDesigns.Transform.Tables

namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

namespace D12
theorem good : ∀ s, ∀ r : Fin 4, Reduced (flat (.power 11) s r.val) (Stencil.streams (.power 11) s r.val) := by decide +kernel
end D12
end
end SphericalDesigns.Construction.Transform

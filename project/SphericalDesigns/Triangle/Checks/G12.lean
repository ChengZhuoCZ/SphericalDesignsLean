import SphericalDesigns.Triangle.Checks.R12_1_14

namespace SphericalDesigns.Construction.Triangle.G12
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S12.spec := by decide +kernel

theorem e13 : Ends S12.spec 13 :=
  ⟨_,_,R12_1_14.check,R12_1_14.check⟩

theorem interval : Interval 13 14 :=
  cover region e13 (fun h => False.elim (Nat.lt_irrefl 14 h))

end
end SphericalDesigns.Construction.Triangle.G12

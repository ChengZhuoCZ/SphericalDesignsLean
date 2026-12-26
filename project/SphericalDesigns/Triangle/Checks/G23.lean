import SphericalDesigns.Triangle.Checks.R23_0_41

namespace SphericalDesigns.Construction.Triangle.G23
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S23.spec := by decide +kernel

theorem e40 : Ends S23.spec 40 :=
  ⟨_,_,R23_0_41.check,R23_0_41.check⟩

theorem interval : Interval 40 41 :=
  cover region e40 (fun h => False.elim (Nat.lt_irrefl 41 h))

end
end SphericalDesigns.Construction.Triangle.G23

import SphericalDesigns.Triangle.Checks.R04_0_5

namespace SphericalDesigns.Construction.Triangle.G04
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S04.spec := by decide +kernel

theorem e4 : Ends S04.spec 4 :=
  ⟨_,_,R04_0_5.check,R04_0_5.check⟩

theorem interval : Interval 4 5 :=
  cover region e4 (fun h => False.elim (Nat.lt_irrefl 5 h))

end
end SphericalDesigns.Construction.Triangle.G04

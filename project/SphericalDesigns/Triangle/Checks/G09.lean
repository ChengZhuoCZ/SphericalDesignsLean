import SphericalDesigns.Triangle.Checks.R09_1_10

namespace SphericalDesigns.Construction.Triangle.G09
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S09.spec := by decide +kernel

theorem e9 : Ends S09.spec 9 :=
  ⟨_,_,R09_1_10.check,R09_1_10.check⟩

theorem interval : Interval 9 10 :=
  cover region e9 (fun h => False.elim (Nat.lt_irrefl 10 h))

end
end SphericalDesigns.Construction.Triangle.G09

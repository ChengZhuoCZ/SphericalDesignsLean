import SphericalDesigns.Triangle.Checks.R03_1_4

namespace SphericalDesigns.Construction.Triangle.G03
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S03.spec := by decide +kernel

theorem e3 : Ends S03.spec 3 :=
  ⟨_,_,R03_1_4.check,R03_1_4.check⟩

theorem interval : Interval 3 4 :=
  cover region e3 (fun h => False.elim (Nat.lt_irrefl 4 h))

end
end SphericalDesigns.Construction.Triangle.G03

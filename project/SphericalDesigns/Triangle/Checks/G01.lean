import SphericalDesigns.Triangle.Checks.R01_1_2

namespace SphericalDesigns.Construction.Triangle.G01
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S01.spec := by decide +kernel

theorem e1 : Ends S01.spec 1 :=
  ⟨_,_,R01_1_2.check,R01_1_2.check⟩

theorem interval : Interval 1 2 :=
  cover region e1 (fun h => False.elim (Nat.lt_irrefl 2 h))

end
end SphericalDesigns.Construction.Triangle.G01

import SphericalDesigns.Triangle.Checks.R07_1_8

namespace SphericalDesigns.Construction.Triangle.G07
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S07.spec := by decide +kernel

theorem e7 : Ends S07.spec 7 :=
  ⟨_,_,R07_1_8.check,R07_1_8.check⟩

theorem interval : Interval 7 8 :=
  cover region e7 (fun h => False.elim (Nat.lt_irrefl 8 h))

end
end SphericalDesigns.Construction.Triangle.G07

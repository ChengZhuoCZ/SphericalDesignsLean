import SphericalDesigns.Triangle.Checks.R26_1_50

namespace SphericalDesigns.Construction.Triangle.G26
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S26.spec := by decide +kernel

theorem e49 : Ends S26.spec 49 :=
  ⟨_,_,R26_1_50.check,R26_1_50.check⟩

theorem interval : Interval 49 50 :=
  cover region e49 (fun h => False.elim (Nat.lt_irrefl 50 h))

end
end SphericalDesigns.Construction.Triangle.G26

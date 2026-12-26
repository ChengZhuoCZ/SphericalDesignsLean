import SphericalDesigns.Triangle.Checks.R20_1_34

namespace SphericalDesigns.Construction.Triangle.G20
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S20.spec := by decide +kernel

theorem e33 : Ends S20.spec 33 :=
  ⟨_,_,R20_1_34.check,R20_1_34.check⟩

theorem interval : Interval 33 34 :=
  cover region e33 (fun h => False.elim (Nat.lt_irrefl 34 h))

end
end SphericalDesigns.Construction.Triangle.G20

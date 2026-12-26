import SphericalDesigns.Triangle.Checks.R06_0_7

namespace SphericalDesigns.Construction.Triangle.G06
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S06.spec := by decide +kernel

theorem e6 : Ends S06.spec 6 :=
  ⟨_,_,R06_0_7.check,R06_0_7.check⟩

theorem interval : Interval 6 7 :=
  cover region e6 (fun h => False.elim (Nat.lt_irrefl 7 h))

end
end SphericalDesigns.Construction.Triangle.G06

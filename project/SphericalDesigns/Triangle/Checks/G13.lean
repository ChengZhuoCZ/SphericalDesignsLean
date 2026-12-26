import SphericalDesigns.Triangle.Checks.R13_0_15

namespace SphericalDesigns.Construction.Triangle.G13
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S13.spec := by decide +kernel

theorem e14 : Ends S13.spec 14 :=
  ⟨_,_,R13_0_15.check,R13_0_15.check⟩

theorem interval : Interval 14 15 :=
  cover region e14 (fun h => False.elim (Nat.lt_irrefl 15 h))

end
end SphericalDesigns.Construction.Triangle.G13

import SphericalDesigns.Triangle.Checks.R11_0_13

namespace SphericalDesigns.Construction.Triangle.G11
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S11.spec := by decide +kernel

theorem e12 : Ends S11.spec 12 :=
  ⟨_,_,R11_0_13.check,R11_0_13.check⟩

theorem interval : Interval 12 13 :=
  cover region e12 (fun h => False.elim (Nat.lt_irrefl 13 h))

end
end SphericalDesigns.Construction.Triangle.G11

import SphericalDesigns.Triangle.Checks.R19_0_33

namespace SphericalDesigns.Construction.Triangle.G19
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S19.spec := by decide +kernel

theorem e32 : Ends S19.spec 32 :=
  ⟨_,_,R19_0_33.check,R19_0_33.check⟩

theorem interval : Interval 32 33 :=
  cover region e32 (fun h => False.elim (Nat.lt_irrefl 33 h))

end
end SphericalDesigns.Construction.Triangle.G19

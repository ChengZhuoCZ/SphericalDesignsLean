import SphericalDesigns.Triangle.Checks.R02_0_3

namespace SphericalDesigns.Construction.Triangle.G02
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S02.spec := by decide +kernel

theorem e2 : Ends S02.spec 2 :=
  ⟨_,_,R02_0_3.check,R02_0_3.check⟩

theorem interval : Interval 2 3 :=
  cover region e2 (fun h => False.elim (Nat.lt_irrefl 3 h))

end
end SphericalDesigns.Construction.Triangle.G02

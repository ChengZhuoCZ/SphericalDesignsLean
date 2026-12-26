import SphericalDesigns.Triangle.Checks.R08_0_9

namespace SphericalDesigns.Construction.Triangle.G08
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S08.spec := by decide +kernel

theorem e8 : Ends S08.spec 8 :=
  ⟨_,_,R08_0_9.check,R08_0_9.check⟩

theorem interval : Interval 8 9 :=
  cover region e8 (fun h => False.elim (Nat.lt_irrefl 9 h))

end
end SphericalDesigns.Construction.Triangle.G08

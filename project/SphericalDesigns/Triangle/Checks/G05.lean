import SphericalDesigns.Triangle.Checks.R05_1_6

namespace SphericalDesigns.Construction.Triangle.G05
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S05.spec := by decide +kernel

theorem e5 : Ends S05.spec 5 :=
  ⟨_,_,R05_1_6.check,R05_1_6.check⟩

theorem interval : Interval 5 6 :=
  cover region e5 (fun h => False.elim (Nat.lt_irrefl 6 h))

end
end SphericalDesigns.Construction.Triangle.G05

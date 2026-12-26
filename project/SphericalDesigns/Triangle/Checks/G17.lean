import SphericalDesigns.Triangle.Checks.R17_1_24

namespace SphericalDesigns.Construction.Triangle.G17
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S17.spec := by decide +kernel

theorem e23 : Ends S17.spec 23 :=
  ⟨_,_,R17_1_24.check,R17_1_24.check⟩

theorem interval : Interval 23 24 :=
  cover region e23 (fun h => False.elim (Nat.lt_irrefl 24 h))

end
end SphericalDesigns.Construction.Triangle.G17

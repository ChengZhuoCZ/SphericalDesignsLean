import SphericalDesigns.Triangle.Checks.R24_1_42

namespace SphericalDesigns.Construction.Triangle.G24
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S24.spec := by decide +kernel

theorem e41 : Ends S24.spec 41 :=
  ⟨_,_,R24_1_42.check,R24_1_42.check⟩

theorem interval : Interval 41 42 :=
  cover region e41 (fun h => False.elim (Nat.lt_irrefl 42 h))

end
end SphericalDesigns.Construction.Triangle.G24

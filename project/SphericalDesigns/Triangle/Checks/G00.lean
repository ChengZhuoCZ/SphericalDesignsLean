import SphericalDesigns.Triangle.Checks.R00_0_1

namespace SphericalDesigns.Construction.Triangle.G00
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S00.spec := by decide +kernel

theorem e0 : Ends S00.spec 0 :=
  ⟨_,_,R00_0_1.check,R00_0_1.check⟩

theorem interval : Interval 0 1 :=
  cover region e0 (fun h => False.elim (Nat.lt_irrefl 1 h))

end
end SphericalDesigns.Construction.Triangle.G00

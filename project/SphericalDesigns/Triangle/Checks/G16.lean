import SphericalDesigns.Triangle.Checks.R16_0_23

namespace SphericalDesigns.Construction.Triangle.G16
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S16.spec := by decide +kernel

theorem e22 : Ends S16.spec 22 :=
  ⟨_,_,R16_0_23.check,R16_0_23.check⟩

theorem interval : Interval 22 23 :=
  cover region e22 (fun h => False.elim (Nat.lt_irrefl 23 h))

end
end SphericalDesigns.Construction.Triangle.G16

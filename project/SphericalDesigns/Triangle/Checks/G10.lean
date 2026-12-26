import SphericalDesigns.Triangle.Checks.R10_0_11
import SphericalDesigns.Triangle.Checks.R10_0_12
import SphericalDesigns.Triangle.Checks.R10_1_11
import SphericalDesigns.Triangle.Checks.R10_1_12

namespace SphericalDesigns.Construction.Triangle.G10
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S10.spec := by decide +kernel

theorem e10 : Ends S10.spec 10 :=
  ⟨_,_,R10_0_11.check,R10_0_12.check⟩

theorem e11 : Ends S10.spec 11 :=
  ⟨_,_,R10_1_11.check,R10_1_12.check⟩

theorem interval : Interval 10 12 :=
  cover region e10 (fun _ => e11)

end
end SphericalDesigns.Construction.Triangle.G10

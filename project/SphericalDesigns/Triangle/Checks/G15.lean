import SphericalDesigns.Triangle.Checks.R15_0_19
import SphericalDesigns.Triangle.Checks.R15_0_22
import SphericalDesigns.Triangle.Checks.R15_1_19
import SphericalDesigns.Triangle.Checks.R15_1_22

namespace SphericalDesigns.Construction.Triangle.G15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S15.spec := by decide +kernel

theorem e18 : Ends S15.spec 18 :=
  ⟨_,_,R15_0_19.check,R15_0_22.check⟩

theorem e19 : Ends S15.spec 19 :=
  ⟨_,_,R15_1_19.check,R15_1_22.check⟩

theorem interval : Interval 18 22 :=
  cover region e18 (fun _ => e19)

end
end SphericalDesigns.Construction.Triangle.G15

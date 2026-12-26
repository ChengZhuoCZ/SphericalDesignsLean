import SphericalDesigns.Triangle.Checks.R21_0_35
import SphericalDesigns.Triangle.Checks.R21_0_38
import SphericalDesigns.Triangle.Checks.R21_1_35
import SphericalDesigns.Triangle.Checks.R21_1_38

namespace SphericalDesigns.Construction.Triangle.G21
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S21.spec := by decide +kernel

theorem e34 : Ends S21.spec 34 :=
  ⟨_,_,R21_0_35.check,R21_0_38.check⟩

theorem e35 : Ends S21.spec 35 :=
  ⟨_,_,R21_1_35.check,R21_1_38.check⟩

theorem interval : Interval 34 38 :=
  cover region e34 (fun _ => e35)

end
end SphericalDesigns.Construction.Triangle.G21

import SphericalDesigns.Triangle.Checks.R35_0_146
import SphericalDesigns.Triangle.Checks.R35_0_153
import SphericalDesigns.Triangle.Checks.R35_1_146
import SphericalDesigns.Triangle.Checks.R35_1_153

namespace SphericalDesigns.Construction.Triangle.G35
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S35.spec := by decide +kernel

theorem e145 : Ends S35.spec 145 :=
  ⟨_,_,R35_1_146.check,R35_1_153.check⟩

theorem e146 : Ends S35.spec 146 :=
  ⟨_,_,R35_0_146.check,R35_0_153.check⟩

theorem interval : Interval 145 153 :=
  cover region e145 (fun _ => e146)

end
end SphericalDesigns.Construction.Triangle.G35

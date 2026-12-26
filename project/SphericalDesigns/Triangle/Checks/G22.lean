import SphericalDesigns.Triangle.Checks.R22_0_39
import SphericalDesigns.Triangle.Checks.R22_0_40
import SphericalDesigns.Triangle.Checks.R22_1_39
import SphericalDesigns.Triangle.Checks.R22_1_40

namespace SphericalDesigns.Construction.Triangle.G22
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S22.spec := by decide +kernel

theorem e38 : Ends S22.spec 38 :=
  ⟨_,_,R22_0_39.check,R22_0_40.check⟩

theorem e39 : Ends S22.spec 39 :=
  ⟨_,_,R22_1_39.check,R22_1_40.check⟩

theorem interval : Interval 38 40 :=
  cover region e38 (fun _ => e39)

end
end SphericalDesigns.Construction.Triangle.G22

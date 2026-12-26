import SphericalDesigns.Triangle.Checks.R28_0_61
import SphericalDesigns.Triangle.Checks.R28_0_66
import SphericalDesigns.Triangle.Checks.R28_1_61
import SphericalDesigns.Triangle.Checks.R28_1_66

namespace SphericalDesigns.Construction.Triangle.G28
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S28.spec := by decide +kernel

theorem e60 : Ends S28.spec 60 :=
  ⟨_,_,R28_0_61.check,R28_0_66.check⟩

theorem e61 : Ends S28.spec 61 :=
  ⟨_,_,R28_1_61.check,R28_1_66.check⟩

theorem interval : Interval 60 66 :=
  cover region e60 (fun _ => e61)

end
end SphericalDesigns.Construction.Triangle.G28

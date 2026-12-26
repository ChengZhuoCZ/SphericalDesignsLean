import SphericalDesigns.Triangle.Checks.R29_0_67
import SphericalDesigns.Triangle.Checks.R29_0_77
import SphericalDesigns.Triangle.Checks.R29_1_67
import SphericalDesigns.Triangle.Checks.R29_1_77

namespace SphericalDesigns.Construction.Triangle.G29
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S29.spec := by decide +kernel

theorem e66 : Ends S29.spec 66 :=
  ⟨_,_,R29_0_67.check,R29_0_77.check⟩

theorem e67 : Ends S29.spec 67 :=
  ⟨_,_,R29_1_67.check,R29_1_77.check⟩

theorem interval : Interval 66 77 :=
  cover region e66 (fun _ => e67)

end
end SphericalDesigns.Construction.Triangle.G29

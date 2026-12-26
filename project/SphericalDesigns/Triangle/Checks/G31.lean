import SphericalDesigns.Triangle.Checks.R31_0_86
import SphericalDesigns.Triangle.Checks.R31_0_100
import SphericalDesigns.Triangle.Checks.R31_1_86
import SphericalDesigns.Triangle.Checks.R31_1_100

namespace SphericalDesigns.Construction.Triangle.G31
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S31.spec := by decide +kernel

theorem e85 : Ends S31.spec 85 :=
  ⟨_,_,R31_1_86.check,R31_1_100.check⟩

theorem e86 : Ends S31.spec 86 :=
  ⟨_,_,R31_0_86.check,R31_0_100.check⟩

theorem interval : Interval 85 100 :=
  cover region e85 (fun _ => e86)

end
end SphericalDesigns.Construction.Triangle.G31

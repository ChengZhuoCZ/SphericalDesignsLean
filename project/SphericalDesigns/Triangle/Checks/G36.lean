import SphericalDesigns.Triangle.Checks.R36_0_154
import SphericalDesigns.Triangle.Checks.R36_0_159
import SphericalDesigns.Triangle.Checks.R36_1_154
import SphericalDesigns.Triangle.Checks.R36_1_159

namespace SphericalDesigns.Construction.Triangle.G36
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S36.spec := by decide +kernel

theorem e153 : Ends S36.spec 153 :=
  ⟨_,_,R36_1_154.check,R36_1_159.check⟩

theorem e154 : Ends S36.spec 154 :=
  ⟨_,_,R36_0_154.check,R36_0_159.check⟩

theorem interval : Interval 153 159 :=
  cover region e153 (fun _ => e154)

end
end SphericalDesigns.Construction.Triangle.G36

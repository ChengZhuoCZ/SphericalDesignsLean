import SphericalDesigns.Triangle.Checks.R14_0_16
import SphericalDesigns.Triangle.Checks.R14_0_18
import SphericalDesigns.Triangle.Checks.R14_1_16
import SphericalDesigns.Triangle.Checks.R14_1_18

namespace SphericalDesigns.Construction.Triangle.G14
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S14.spec := by decide +kernel

theorem e15 : Ends S14.spec 15 :=
  ⟨_,_,R14_1_16.check,R14_1_18.check⟩

theorem e16 : Ends S14.spec 16 :=
  ⟨_,_,R14_0_16.check,R14_0_18.check⟩

theorem interval : Interval 15 18 :=
  cover region e15 (fun _ => e16)

end
end SphericalDesigns.Construction.Triangle.G14

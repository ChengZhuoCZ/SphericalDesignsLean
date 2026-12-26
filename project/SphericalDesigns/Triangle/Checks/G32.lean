import SphericalDesigns.Triangle.Checks.R32_0_101
import SphericalDesigns.Triangle.Checks.R32_0_113
import SphericalDesigns.Triangle.Checks.R32_1_101
import SphericalDesigns.Triangle.Checks.R32_1_113

namespace SphericalDesigns.Construction.Triangle.G32
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S32.spec := by decide +kernel

theorem e100 : Ends S32.spec 100 :=
  ⟨_,_,R32_0_101.check,R32_0_113.check⟩

theorem e101 : Ends S32.spec 101 :=
  ⟨_,_,R32_1_101.check,R32_1_113.check⟩

theorem interval : Interval 100 113 :=
  cover region e100 (fun _ => e101)

end
end SphericalDesigns.Construction.Triangle.G32

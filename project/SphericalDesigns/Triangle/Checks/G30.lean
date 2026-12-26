import SphericalDesigns.Triangle.Checks.R30_0_78
import SphericalDesigns.Triangle.Checks.R30_0_85
import SphericalDesigns.Triangle.Checks.R30_1_78
import SphericalDesigns.Triangle.Checks.R30_1_85

namespace SphericalDesigns.Construction.Triangle.G30
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S30.spec := by decide +kernel

theorem e77 : Ends S30.spec 77 :=
  ⟨_,_,R30_1_78.check,R30_1_85.check⟩

theorem e78 : Ends S30.spec 78 :=
  ⟨_,_,R30_0_78.check,R30_0_85.check⟩

theorem interval : Interval 77 85 :=
  cover region e77 (fun _ => e78)

end
end SphericalDesigns.Construction.Triangle.G30

import SphericalDesigns.Triangle.Checks.R45_0_301
import SphericalDesigns.Triangle.Checks.R45_0_306
import SphericalDesigns.Triangle.Checks.R45_1_301
import SphericalDesigns.Triangle.Checks.R45_1_306

namespace SphericalDesigns.Construction.Triangle.G45
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S45.spec := by decide +kernel

theorem e300 : Ends S45.spec 300 :=
  ⟨_,_,R45_0_301.check,R45_0_306.check⟩

theorem e301 : Ends S45.spec 301 :=
  ⟨_,_,R45_1_301.check,R45_1_306.check⟩

theorem interval : Interval 300 306 :=
  cover region e300 (fun _ => e301)

end
end SphericalDesigns.Construction.Triangle.G45

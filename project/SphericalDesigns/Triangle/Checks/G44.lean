import SphericalDesigns.Triangle.Checks.R44_0_287
import SphericalDesigns.Triangle.Checks.R44_0_300
import SphericalDesigns.Triangle.Checks.R44_1_287
import SphericalDesigns.Triangle.Checks.R44_1_300

namespace SphericalDesigns.Construction.Triangle.G44
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S44.spec := by decide +kernel

theorem e286 : Ends S44.spec 286 :=
  ⟨_,_,R44_0_287.check,R44_0_300.check⟩

theorem e287 : Ends S44.spec 287 :=
  ⟨_,_,R44_1_287.check,R44_1_300.check⟩

theorem interval : Interval 286 300 :=
  cover region e286 (fun _ => e287)

end
end SphericalDesigns.Construction.Triangle.G44

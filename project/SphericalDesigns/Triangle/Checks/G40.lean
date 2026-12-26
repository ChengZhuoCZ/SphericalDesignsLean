import SphericalDesigns.Triangle.Checks.R40_0_191
import SphericalDesigns.Triangle.Checks.R40_0_206
import SphericalDesigns.Triangle.Checks.R40_1_191
import SphericalDesigns.Triangle.Checks.R40_1_206

namespace SphericalDesigns.Construction.Triangle.G40
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S40.spec := by decide +kernel

theorem e190 : Ends S40.spec 190 :=
  ⟨_,_,R40_0_191.check,R40_0_206.check⟩

theorem e191 : Ends S40.spec 191 :=
  ⟨_,_,R40_1_191.check,R40_1_206.check⟩

theorem interval : Interval 190 206 :=
  cover region e190 (fun _ => e191)

end
end SphericalDesigns.Construction.Triangle.G40

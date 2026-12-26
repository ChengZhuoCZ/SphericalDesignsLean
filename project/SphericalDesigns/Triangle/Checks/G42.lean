import SphericalDesigns.Triangle.Checks.R42_0_231
import SphericalDesigns.Triangle.Checks.R42_0_262
import SphericalDesigns.Triangle.Checks.R42_1_231
import SphericalDesigns.Triangle.Checks.R42_1_262

namespace SphericalDesigns.Construction.Triangle.G42
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S42.spec := by decide +kernel

theorem e230 : Ends S42.spec 230 :=
  ⟨_,_,R42_0_231.check,R42_0_262.check⟩

theorem e231 : Ends S42.spec 231 :=
  ⟨_,_,R42_1_231.check,R42_1_262.check⟩

theorem interval : Interval 230 262 :=
  cover region e230 (fun _ => e231)

end
end SphericalDesigns.Construction.Triangle.G42

import SphericalDesigns.Triangle.Checks.R41_0_207
import SphericalDesigns.Triangle.Checks.R41_0_230
import SphericalDesigns.Triangle.Checks.R41_1_207
import SphericalDesigns.Triangle.Checks.R41_1_230

namespace SphericalDesigns.Construction.Triangle.G41
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S41.spec := by decide +kernel

theorem e206 : Ends S41.spec 206 :=
  ⟨_,_,R41_0_207.check,R41_0_230.check⟩

theorem e207 : Ends S41.spec 207 :=
  ⟨_,_,R41_1_207.check,R41_1_230.check⟩

theorem interval : Interval 206 230 :=
  cover region e206 (fun _ => e207)

end
end SphericalDesigns.Construction.Triangle.G41

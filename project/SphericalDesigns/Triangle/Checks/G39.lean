import SphericalDesigns.Triangle.Checks.R39_0_188
import SphericalDesigns.Triangle.Checks.R39_0_190
import SphericalDesigns.Triangle.Checks.R39_1_188
import SphericalDesigns.Triangle.Checks.R39_1_190

namespace SphericalDesigns.Construction.Triangle.G39
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S39.spec := by decide +kernel

theorem e187 : Ends S39.spec 187 :=
  ⟨_,_,R39_1_188.check,R39_1_190.check⟩

theorem e188 : Ends S39.spec 188 :=
  ⟨_,_,R39_0_188.check,R39_0_190.check⟩

theorem interval : Interval 187 190 :=
  cover region e187 (fun _ => e188)

end
end SphericalDesigns.Construction.Triangle.G39

import SphericalDesigns.Triangle.Checks.R34_0_128
import SphericalDesigns.Triangle.Checks.R34_0_145
import SphericalDesigns.Triangle.Checks.R34_1_128
import SphericalDesigns.Triangle.Checks.R34_1_145

namespace SphericalDesigns.Construction.Triangle.G34
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S34.spec := by decide +kernel

theorem e127 : Ends S34.spec 127 :=
  ⟨_,_,R34_1_128.check,R34_1_145.check⟩

theorem e128 : Ends S34.spec 128 :=
  ⟨_,_,R34_0_128.check,R34_0_145.check⟩

theorem interval : Interval 127 145 :=
  cover region e127 (fun _ => e128)

end
end SphericalDesigns.Construction.Triangle.G34

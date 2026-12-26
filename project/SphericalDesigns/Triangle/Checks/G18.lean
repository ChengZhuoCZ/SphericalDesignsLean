import SphericalDesigns.Triangle.Checks.R18_0_25
import SphericalDesigns.Triangle.Checks.R18_0_32
import SphericalDesigns.Triangle.Checks.R18_1_25
import SphericalDesigns.Triangle.Checks.R18_1_32

namespace SphericalDesigns.Construction.Triangle.G18
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S18.spec := by decide +kernel

theorem e24 : Ends S18.spec 24 :=
  ⟨_,_,R18_0_25.check,R18_0_32.check⟩

theorem e25 : Ends S18.spec 25 :=
  ⟨_,_,R18_1_25.check,R18_1_32.check⟩

theorem interval : Interval 24 32 :=
  cover region e24 (fun _ => e25)

end
end SphericalDesigns.Construction.Triangle.G18

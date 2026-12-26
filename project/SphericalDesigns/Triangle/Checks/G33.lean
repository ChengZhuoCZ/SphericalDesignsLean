import SphericalDesigns.Triangle.Checks.R33_0_114
import SphericalDesigns.Triangle.Checks.R33_0_127
import SphericalDesigns.Triangle.Checks.R33_1_114
import SphericalDesigns.Triangle.Checks.R33_1_127

namespace SphericalDesigns.Construction.Triangle.G33
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S33.spec := by decide +kernel

theorem e113 : Ends S33.spec 113 :=
  ⟨_,_,R33_1_114.check,R33_1_127.check⟩

theorem e114 : Ends S33.spec 114 :=
  ⟨_,_,R33_0_114.check,R33_0_127.check⟩

theorem interval : Interval 113 127 :=
  cover region e113 (fun _ => e114)

end
end SphericalDesigns.Construction.Triangle.G33

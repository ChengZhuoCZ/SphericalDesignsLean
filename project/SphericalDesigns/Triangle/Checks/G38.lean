import SphericalDesigns.Triangle.Checks.R38_0_167
import SphericalDesigns.Triangle.Checks.R38_0_187
import SphericalDesigns.Triangle.Checks.R38_1_167
import SphericalDesigns.Triangle.Checks.R38_1_187

namespace SphericalDesigns.Construction.Triangle.G38
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S38.spec := by decide +kernel

theorem e166 : Ends S38.spec 166 :=
  ⟨_,_,R38_0_167.check,R38_0_187.check⟩

theorem e167 : Ends S38.spec 167 :=
  ⟨_,_,R38_1_167.check,R38_1_187.check⟩

theorem interval : Interval 166 187 :=
  cover region e166 (fun _ => e167)

end
end SphericalDesigns.Construction.Triangle.G38

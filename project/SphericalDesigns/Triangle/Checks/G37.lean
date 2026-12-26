import SphericalDesigns.Triangle.Checks.R37_0_160
import SphericalDesigns.Triangle.Checks.R37_0_166
import SphericalDesigns.Triangle.Checks.R37_1_160
import SphericalDesigns.Triangle.Checks.R37_1_166

namespace SphericalDesigns.Construction.Triangle.G37
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S37.spec := by decide +kernel

theorem e159 : Ends S37.spec 159 :=
  ⟨_,_,R37_1_160.check,R37_1_166.check⟩

theorem e160 : Ends S37.spec 160 :=
  ⟨_,_,R37_0_160.check,R37_0_166.check⟩

theorem interval : Interval 159 166 :=
  cover region e159 (fun _ => e160)

end
end SphericalDesigns.Construction.Triangle.G37

import SphericalDesigns.Triangle.Checks.R43_0_263
import SphericalDesigns.Triangle.Checks.R43_0_286
import SphericalDesigns.Triangle.Checks.R43_1_263
import SphericalDesigns.Triangle.Checks.R43_1_286

namespace SphericalDesigns.Construction.Triangle.G43
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S43.spec := by decide +kernel

theorem e262 : Ends S43.spec 262 :=
  ⟨_,_,R43_0_263.check,R43_0_286.check⟩

theorem e263 : Ends S43.spec 263 :=
  ⟨_,_,R43_1_263.check,R43_1_286.check⟩

theorem interval : Interval 262 286 :=
  cover region e262 (fun _ => e263)

end
end SphericalDesigns.Construction.Triangle.G43

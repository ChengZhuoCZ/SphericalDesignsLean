import SphericalDesigns.Triangle.Checks.R46_0_307
import SphericalDesigns.Triangle.Checks.R46_0_308
import SphericalDesigns.Triangle.Checks.R46_1_307
import SphericalDesigns.Triangle.Checks.R46_1_308

namespace SphericalDesigns.Construction.Triangle.G46
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S46.spec := by decide +kernel

theorem e306 : Ends S46.spec 306 :=
  ⟨_,_,R46_0_307.check,R46_0_308.check⟩

theorem e307 : Ends S46.spec 307 :=
  ⟨_,_,R46_1_307.check,R46_1_308.check⟩

theorem interval : Interval 306 308 :=
  cover region e306 (fun _ => e307)

end
end SphericalDesigns.Construction.Triangle.G46

import SphericalDesigns.Triangle.Checks.R25_0_43
import SphericalDesigns.Triangle.Checks.R25_0_49
import SphericalDesigns.Triangle.Checks.R25_1_43
import SphericalDesigns.Triangle.Checks.R25_1_49

namespace SphericalDesigns.Construction.Triangle.G25
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S25.spec := by decide +kernel

theorem e42 : Ends S25.spec 42 :=
  ⟨_,_,R25_0_43.check,R25_0_49.check⟩

theorem e43 : Ends S25.spec 43 :=
  ⟨_,_,R25_1_43.check,R25_1_49.check⟩

theorem interval : Interval 42 49 :=
  cover region e42 (fun _ => e43)

end
end SphericalDesigns.Construction.Triangle.G25

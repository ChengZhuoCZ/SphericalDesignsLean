import SphericalDesigns.Triangle.Checks.R27_0_51
import SphericalDesigns.Triangle.Checks.R27_0_60
import SphericalDesigns.Triangle.Checks.R27_1_51
import SphericalDesigns.Triangle.Checks.R27_1_60

namespace SphericalDesigns.Construction.Triangle.G27
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S27.spec := by decide +kernel

theorem e50 : Ends S27.spec 50 :=
  ⟨_,_,R27_0_51.check,R27_0_60.check⟩

theorem e51 : Ends S27.spec 51 :=
  ⟨_,_,R27_1_51.check,R27_1_60.check⟩

theorem interval : Interval 50 60 :=
  cover region e50 (fun _ => e51)

end
end SphericalDesigns.Construction.Triangle.G27

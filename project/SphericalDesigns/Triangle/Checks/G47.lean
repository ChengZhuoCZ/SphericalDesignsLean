import SphericalDesigns.Triangle.Checks.R47_0_309

namespace SphericalDesigns.Construction.Triangle.G47
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem region : Region S47.spec := by decide +kernel

theorem e308 : Ends S47.spec 308 :=
  ⟨_,_,R47_0_309.check,R47_0_309.check⟩

theorem interval : Interval 308 309 :=
  cover region e308 (fun h => False.elim (Nat.lt_irrefl 309 h))

end
end SphericalDesigns.Construction.Triangle.G47

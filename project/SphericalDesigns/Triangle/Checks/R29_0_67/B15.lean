import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K29_0_67
import SphericalDesigns.Gram.Sets.S29
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R29_0_67.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S29.sheet tables 2 K29_0_67.table 66 66 900 = true := by decide +kernel
theorem r901 : test S29.sheet tables 2 K29_0_67.table 66 66 901 = true := by decide +kernel
theorem r902 : test S29.sheet tables 2 K29_0_67.table 66 66 902 = true := by decide +kernel

theorem ok : Run S29.sheet tables 2 K29_0_67.table 66 66 900 3 :=
  (append (single r900) (append (single r901) (single r902)))

end
end SphericalDesigns.Construction.Triangle.R29_0_67.B15

import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K29_1_67
import SphericalDesigns.Gram.Sets.S29
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R29_1_67.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S29.sheet tables 2 K29_1_67.table 66 67 900 = true := by decide +kernel
theorem r901 : test S29.sheet tables 2 K29_1_67.table 66 67 901 = true := by decide +kernel

theorem ok : Run S29.sheet tables 2 K29_1_67.table 66 67 900 2 :=
  (append (single r900) (single r901))

end
end SphericalDesigns.Construction.Triangle.R29_1_67.B15

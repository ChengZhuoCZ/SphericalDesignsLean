import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K39_1_188
import SphericalDesigns.Gram.Sets.S39
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R39_1_188.B14
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r840 : test S39.sheet tables 2 K39_1_188.table 187 187 840 = true := by decide +kernel
theorem r841 : test S39.sheet tables 2 K39_1_188.table 187 187 841 = true := by decide +kernel

theorem ok : Run S39.sheet tables 2 K39_1_188.table 187 187 840 2 :=
  (append (single r840) (single r841))

end
end SphericalDesigns.Construction.Triangle.R39_1_188.B14

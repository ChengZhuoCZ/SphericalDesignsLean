import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K28_1_61
import SphericalDesigns.Gram.Sets.S28
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R28_1_61.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S28.sheet tables 1 K28_1_61.table 60 61 900 = true := by decide +kernel
theorem r901 : test S28.sheet tables 1 K28_1_61.table 60 61 901 = true := by decide +kernel
theorem r902 : test S28.sheet tables 1 K28_1_61.table 60 61 902 = true := by decide +kernel
theorem r903 : test S28.sheet tables 1 K28_1_61.table 60 61 903 = true := by decide +kernel
theorem r904 : test S28.sheet tables 1 K28_1_61.table 60 61 904 = true := by decide +kernel

theorem ok : Run S28.sheet tables 1 K28_1_61.table 60 61 900 5 :=
  (append (append (single r900) (single r901)) (append (single r902) (append (single r903) (single r904))))

end
end SphericalDesigns.Construction.Triangle.R28_1_61.B15

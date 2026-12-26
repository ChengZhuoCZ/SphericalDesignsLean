import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K28_0_66
import SphericalDesigns.Gram.Sets.S28
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R28_0_66.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S28.sheet tables 1 K28_0_66.table 65 60 900 = true := by decide +kernel
theorem r901 : test S28.sheet tables 1 K28_0_66.table 65 60 901 = true := by decide +kernel
theorem r902 : test S28.sheet tables 1 K28_0_66.table 65 60 902 = true := by decide +kernel
theorem r903 : test S28.sheet tables 1 K28_0_66.table 65 60 903 = true := by decide +kernel
theorem r904 : test S28.sheet tables 1 K28_0_66.table 65 60 904 = true := by decide +kernel
theorem r905 : test S28.sheet tables 1 K28_0_66.table 65 60 905 = true := by decide +kernel

theorem ok : Run S28.sheet tables 1 K28_0_66.table 65 60 900 6 :=
  (append (append (single r900) (append (single r901) (single r902))) (append (single r903) (append (single r904) (single r905))))

end
end SphericalDesigns.Construction.Triangle.R28_0_66.B15

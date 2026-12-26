import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K25_1_43
import SphericalDesigns.Gram.Sets.S25
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R25_1_43.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S25.sheet tables 1 K25_1_43.table 42 43 900 = true := by decide +kernel
theorem r901 : test S25.sheet tables 1 K25_1_43.table 42 43 901 = true := by decide +kernel
theorem r902 : test S25.sheet tables 1 K25_1_43.table 42 43 902 = true := by decide +kernel
theorem r903 : test S25.sheet tables 1 K25_1_43.table 42 43 903 = true := by decide +kernel
theorem r904 : test S25.sheet tables 1 K25_1_43.table 42 43 904 = true := by decide +kernel
theorem r905 : test S25.sheet tables 1 K25_1_43.table 42 43 905 = true := by decide +kernel
theorem r906 : test S25.sheet tables 1 K25_1_43.table 42 43 906 = true := by decide +kernel
theorem r907 : test S25.sheet tables 1 K25_1_43.table 42 43 907 = true := by decide +kernel
theorem r908 : test S25.sheet tables 1 K25_1_43.table 42 43 908 = true := by decide +kernel
theorem r909 : test S25.sheet tables 1 K25_1_43.table 42 43 909 = true := by decide +kernel
theorem r910 : test S25.sheet tables 1 K25_1_43.table 42 43 910 = true := by decide +kernel
theorem r911 : test S25.sheet tables 1 K25_1_43.table 42 43 911 = true := by decide +kernel
theorem r912 : test S25.sheet tables 1 K25_1_43.table 42 43 912 = true := by decide +kernel
theorem r913 : test S25.sheet tables 1 K25_1_43.table 42 43 913 = true := by decide +kernel

theorem ok : Run S25.sheet tables 1 K25_1_43.table 42 43 900 14 :=
  (append (append (append (single r900) (append (single r901) (single r902))) (append (append (single r903) (single r904)) (append (single r905) (single r906)))) (append (append (single r907) (append (single r908) (single r909))) (append (append (single r910) (single r911)) (append (single r912) (single r913)))))

end
end SphericalDesigns.Construction.Triangle.R25_1_43.B15

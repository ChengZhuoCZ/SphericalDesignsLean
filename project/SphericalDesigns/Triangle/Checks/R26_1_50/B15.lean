import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K26_1_50
import SphericalDesigns.Gram.Sets.S26
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R26_1_50.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S26.sheet tables 1 K26_1_50.table 49 49 900 = true := by decide +kernel
theorem r901 : test S26.sheet tables 1 K26_1_50.table 49 49 901 = true := by decide +kernel
theorem r902 : test S26.sheet tables 1 K26_1_50.table 49 49 902 = true := by decide +kernel
theorem r903 : test S26.sheet tables 1 K26_1_50.table 49 49 903 = true := by decide +kernel
theorem r904 : test S26.sheet tables 1 K26_1_50.table 49 49 904 = true := by decide +kernel
theorem r905 : test S26.sheet tables 1 K26_1_50.table 49 49 905 = true := by decide +kernel
theorem r906 : test S26.sheet tables 1 K26_1_50.table 49 49 906 = true := by decide +kernel
theorem r907 : test S26.sheet tables 1 K26_1_50.table 49 49 907 = true := by decide +kernel
theorem r908 : test S26.sheet tables 1 K26_1_50.table 49 49 908 = true := by decide +kernel
theorem r909 : test S26.sheet tables 1 K26_1_50.table 49 49 909 = true := by decide +kernel
theorem r910 : test S26.sheet tables 1 K26_1_50.table 49 49 910 = true := by decide +kernel

theorem ok : Run S26.sheet tables 1 K26_1_50.table 49 49 900 11 :=
  (append (append (append (single r900) (single r901)) (append (single r902) (append (single r903) (single r904)))) (append (append (single r905) (append (single r906) (single r907))) (append (single r908) (append (single r909) (single r910)))))

end
end SphericalDesigns.Construction.Triangle.R26_1_50.B15

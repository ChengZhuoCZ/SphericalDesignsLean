import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K27_1_51
import SphericalDesigns.Gram.Sets.S27
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R27_1_51.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S27.sheet tables 1 K27_1_51.table 50 51 900 = true := by decide +kernel
theorem r901 : test S27.sheet tables 1 K27_1_51.table 50 51 901 = true := by decide +kernel
theorem r902 : test S27.sheet tables 1 K27_1_51.table 50 51 902 = true := by decide +kernel
theorem r903 : test S27.sheet tables 1 K27_1_51.table 50 51 903 = true := by decide +kernel
theorem r904 : test S27.sheet tables 1 K27_1_51.table 50 51 904 = true := by decide +kernel
theorem r905 : test S27.sheet tables 1 K27_1_51.table 50 51 905 = true := by decide +kernel
theorem r906 : test S27.sheet tables 1 K27_1_51.table 50 51 906 = true := by decide +kernel
theorem r907 : test S27.sheet tables 1 K27_1_51.table 50 51 907 = true := by decide +kernel
theorem r908 : test S27.sheet tables 1 K27_1_51.table 50 51 908 = true := by decide +kernel
theorem r909 : test S27.sheet tables 1 K27_1_51.table 50 51 909 = true := by decide +kernel

theorem ok : Run S27.sheet tables 1 K27_1_51.table 50 51 900 10 :=
  (append (append (append (single r900) (single r901)) (append (single r902) (append (single r903) (single r904)))) (append (append (single r905) (single r906)) (append (single r907) (append (single r908) (single r909)))))

end
end SphericalDesigns.Construction.Triangle.R27_1_51.B15

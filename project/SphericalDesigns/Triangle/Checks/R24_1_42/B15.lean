import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K24_1_42
import SphericalDesigns.Gram.Sets.S24
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R24_1_42.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S24.sheet tables 1 K24_1_42.table 41 41 900 = true := by decide +kernel
theorem r901 : test S24.sheet tables 1 K24_1_42.table 41 41 901 = true := by decide +kernel
theorem r902 : test S24.sheet tables 1 K24_1_42.table 41 41 902 = true := by decide +kernel
theorem r903 : test S24.sheet tables 1 K24_1_42.table 41 41 903 = true := by decide +kernel
theorem r904 : test S24.sheet tables 1 K24_1_42.table 41 41 904 = true := by decide +kernel
theorem r905 : test S24.sheet tables 1 K24_1_42.table 41 41 905 = true := by decide +kernel
theorem r906 : test S24.sheet tables 1 K24_1_42.table 41 41 906 = true := by decide +kernel
theorem r907 : test S24.sheet tables 1 K24_1_42.table 41 41 907 = true := by decide +kernel
theorem r908 : test S24.sheet tables 1 K24_1_42.table 41 41 908 = true := by decide +kernel
theorem r909 : test S24.sheet tables 1 K24_1_42.table 41 41 909 = true := by decide +kernel
theorem r910 : test S24.sheet tables 1 K24_1_42.table 41 41 910 = true := by decide +kernel
theorem r911 : test S24.sheet tables 1 K24_1_42.table 41 41 911 = true := by decide +kernel
theorem r912 : test S24.sheet tables 1 K24_1_42.table 41 41 912 = true := by decide +kernel
theorem r913 : test S24.sheet tables 1 K24_1_42.table 41 41 913 = true := by decide +kernel
theorem r914 : test S24.sheet tables 1 K24_1_42.table 41 41 914 = true := by decide +kernel

theorem ok : Run S24.sheet tables 1 K24_1_42.table 41 41 900 15 :=
  (append (append (append (single r900) (append (single r901) (single r902))) (append (append (single r903) (single r904)) (append (single r905) (single r906)))) (append (append (append (single r907) (single r908)) (append (single r909) (single r910))) (append (append (single r911) (single r912)) (append (single r913) (single r914)))))

end
end SphericalDesigns.Construction.Triangle.R24_1_42.B15

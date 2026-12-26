import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K15_1_19
import SphericalDesigns.Gram.Sets.S15
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R15_1_19.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S15.sheet tables 1 K15_1_19.table 18 19 900 = true := by decide +kernel
theorem r901 : test S15.sheet tables 1 K15_1_19.table 18 19 901 = true := by decide +kernel
theorem r902 : test S15.sheet tables 1 K15_1_19.table 18 19 902 = true := by decide +kernel
theorem r903 : test S15.sheet tables 1 K15_1_19.table 18 19 903 = true := by decide +kernel
theorem r904 : test S15.sheet tables 1 K15_1_19.table 18 19 904 = true := by decide +kernel
theorem r905 : test S15.sheet tables 1 K15_1_19.table 18 19 905 = true := by decide +kernel
theorem r906 : test S15.sheet tables 1 K15_1_19.table 18 19 906 = true := by decide +kernel
theorem r907 : test S15.sheet tables 1 K15_1_19.table 18 19 907 = true := by decide +kernel
theorem r908 : test S15.sheet tables 1 K15_1_19.table 18 19 908 = true := by decide +kernel
theorem r909 : test S15.sheet tables 1 K15_1_19.table 18 19 909 = true := by decide +kernel
theorem r910 : test S15.sheet tables 1 K15_1_19.table 18 19 910 = true := by decide +kernel
theorem r911 : test S15.sheet tables 1 K15_1_19.table 18 19 911 = true := by decide +kernel
theorem r912 : test S15.sheet tables 1 K15_1_19.table 18 19 912 = true := by decide +kernel
theorem r913 : test S15.sheet tables 1 K15_1_19.table 18 19 913 = true := by decide +kernel
theorem r914 : test S15.sheet tables 1 K15_1_19.table 18 19 914 = true := by decide +kernel
theorem r915 : test S15.sheet tables 1 K15_1_19.table 18 19 915 = true := by decide +kernel
theorem r916 : test S15.sheet tables 1 K15_1_19.table 18 19 916 = true := by decide +kernel
theorem r917 : test S15.sheet tables 1 K15_1_19.table 18 19 917 = true := by decide +kernel
theorem r918 : test S15.sheet tables 1 K15_1_19.table 18 19 918 = true := by decide +kernel
theorem r919 : test S15.sheet tables 1 K15_1_19.table 18 19 919 = true := by decide +kernel
theorem r920 : test S15.sheet tables 1 K15_1_19.table 18 19 920 = true := by decide +kernel
theorem r921 : test S15.sheet tables 1 K15_1_19.table 18 19 921 = true := by decide +kernel
theorem r922 : test S15.sheet tables 1 K15_1_19.table 18 19 922 = true := by decide +kernel
theorem r923 : test S15.sheet tables 1 K15_1_19.table 18 19 923 = true := by decide +kernel
theorem r924 : test S15.sheet tables 1 K15_1_19.table 18 19 924 = true := by decide +kernel
theorem r925 : test S15.sheet tables 1 K15_1_19.table 18 19 925 = true := by decide +kernel

theorem ok : Run S15.sheet tables 1 K15_1_19.table 18 19 900 26 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (single r903) (append (single r904) (single r905)))) (append (append (single r906) (append (single r907) (single r908))) (append (append (single r909) (single r910)) (append (single r911) (single r912))))) (append (append (append (single r913) (append (single r914) (single r915))) (append (single r916) (append (single r917) (single r918)))) (append (append (single r919) (append (single r920) (single r921))) (append (append (single r922) (single r923)) (append (single r924) (single r925))))))

end
end SphericalDesigns.Construction.Triangle.R15_1_19.B15

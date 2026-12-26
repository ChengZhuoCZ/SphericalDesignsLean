import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K15_0_22
import SphericalDesigns.Gram.Sets.S15
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R15_0_22.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S15.sheet tables 1 K15_0_22.table 21 18 900 = true := by decide +kernel
theorem r901 : test S15.sheet tables 1 K15_0_22.table 21 18 901 = true := by decide +kernel
theorem r902 : test S15.sheet tables 1 K15_0_22.table 21 18 902 = true := by decide +kernel
theorem r903 : test S15.sheet tables 1 K15_0_22.table 21 18 903 = true := by decide +kernel
theorem r904 : test S15.sheet tables 1 K15_0_22.table 21 18 904 = true := by decide +kernel
theorem r905 : test S15.sheet tables 1 K15_0_22.table 21 18 905 = true := by decide +kernel
theorem r906 : test S15.sheet tables 1 K15_0_22.table 21 18 906 = true := by decide +kernel
theorem r907 : test S15.sheet tables 1 K15_0_22.table 21 18 907 = true := by decide +kernel
theorem r908 : test S15.sheet tables 1 K15_0_22.table 21 18 908 = true := by decide +kernel
theorem r909 : test S15.sheet tables 1 K15_0_22.table 21 18 909 = true := by decide +kernel
theorem r910 : test S15.sheet tables 1 K15_0_22.table 21 18 910 = true := by decide +kernel
theorem r911 : test S15.sheet tables 1 K15_0_22.table 21 18 911 = true := by decide +kernel
theorem r912 : test S15.sheet tables 1 K15_0_22.table 21 18 912 = true := by decide +kernel
theorem r913 : test S15.sheet tables 1 K15_0_22.table 21 18 913 = true := by decide +kernel
theorem r914 : test S15.sheet tables 1 K15_0_22.table 21 18 914 = true := by decide +kernel
theorem r915 : test S15.sheet tables 1 K15_0_22.table 21 18 915 = true := by decide +kernel
theorem r916 : test S15.sheet tables 1 K15_0_22.table 21 18 916 = true := by decide +kernel
theorem r917 : test S15.sheet tables 1 K15_0_22.table 21 18 917 = true := by decide +kernel
theorem r918 : test S15.sheet tables 1 K15_0_22.table 21 18 918 = true := by decide +kernel
theorem r919 : test S15.sheet tables 1 K15_0_22.table 21 18 919 = true := by decide +kernel
theorem r920 : test S15.sheet tables 1 K15_0_22.table 21 18 920 = true := by decide +kernel
theorem r921 : test S15.sheet tables 1 K15_0_22.table 21 18 921 = true := by decide +kernel
theorem r922 : test S15.sheet tables 1 K15_0_22.table 21 18 922 = true := by decide +kernel
theorem r923 : test S15.sheet tables 1 K15_0_22.table 21 18 923 = true := by decide +kernel
theorem r924 : test S15.sheet tables 1 K15_0_22.table 21 18 924 = true := by decide +kernel
theorem r925 : test S15.sheet tables 1 K15_0_22.table 21 18 925 = true := by decide +kernel
theorem r926 : test S15.sheet tables 1 K15_0_22.table 21 18 926 = true := by decide +kernel

theorem ok : Run S15.sheet tables 1 K15_0_22.table 21 18 900 27 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (single r903) (append (single r904) (single r905)))) (append (append (single r906) (append (single r907) (single r908))) (append (append (single r909) (single r910)) (append (single r911) (single r912))))) (append (append (append (single r913) (append (single r914) (single r915))) (append (append (single r916) (single r917)) (append (single r918) (single r919)))) (append (append (single r920) (append (single r921) (single r922))) (append (append (single r923) (single r924)) (append (single r925) (single r926))))))

end
end SphericalDesigns.Construction.Triangle.R15_0_22.B15

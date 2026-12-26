import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K14_0_16
import SphericalDesigns.Gram.Sets.S14
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R14_0_16.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S14.sheet tables 1 K14_0_16.table 15 16 900 = true := by decide +kernel
theorem r901 : test S14.sheet tables 1 K14_0_16.table 15 16 901 = true := by decide +kernel
theorem r902 : test S14.sheet tables 1 K14_0_16.table 15 16 902 = true := by decide +kernel
theorem r903 : test S14.sheet tables 1 K14_0_16.table 15 16 903 = true := by decide +kernel
theorem r904 : test S14.sheet tables 1 K14_0_16.table 15 16 904 = true := by decide +kernel
theorem r905 : test S14.sheet tables 1 K14_0_16.table 15 16 905 = true := by decide +kernel
theorem r906 : test S14.sheet tables 1 K14_0_16.table 15 16 906 = true := by decide +kernel
theorem r907 : test S14.sheet tables 1 K14_0_16.table 15 16 907 = true := by decide +kernel
theorem r908 : test S14.sheet tables 1 K14_0_16.table 15 16 908 = true := by decide +kernel
theorem r909 : test S14.sheet tables 1 K14_0_16.table 15 16 909 = true := by decide +kernel
theorem r910 : test S14.sheet tables 1 K14_0_16.table 15 16 910 = true := by decide +kernel
theorem r911 : test S14.sheet tables 1 K14_0_16.table 15 16 911 = true := by decide +kernel
theorem r912 : test S14.sheet tables 1 K14_0_16.table 15 16 912 = true := by decide +kernel
theorem r913 : test S14.sheet tables 1 K14_0_16.table 15 16 913 = true := by decide +kernel
theorem r914 : test S14.sheet tables 1 K14_0_16.table 15 16 914 = true := by decide +kernel
theorem r915 : test S14.sheet tables 1 K14_0_16.table 15 16 915 = true := by decide +kernel
theorem r916 : test S14.sheet tables 1 K14_0_16.table 15 16 916 = true := by decide +kernel
theorem r917 : test S14.sheet tables 1 K14_0_16.table 15 16 917 = true := by decide +kernel
theorem r918 : test S14.sheet tables 1 K14_0_16.table 15 16 918 = true := by decide +kernel
theorem r919 : test S14.sheet tables 1 K14_0_16.table 15 16 919 = true := by decide +kernel
theorem r920 : test S14.sheet tables 1 K14_0_16.table 15 16 920 = true := by decide +kernel
theorem r921 : test S14.sheet tables 1 K14_0_16.table 15 16 921 = true := by decide +kernel
theorem r922 : test S14.sheet tables 1 K14_0_16.table 15 16 922 = true := by decide +kernel
theorem r923 : test S14.sheet tables 1 K14_0_16.table 15 16 923 = true := by decide +kernel
theorem r924 : test S14.sheet tables 1 K14_0_16.table 15 16 924 = true := by decide +kernel
theorem r925 : test S14.sheet tables 1 K14_0_16.table 15 16 925 = true := by decide +kernel
theorem r926 : test S14.sheet tables 1 K14_0_16.table 15 16 926 = true := by decide +kernel
theorem r927 : test S14.sheet tables 1 K14_0_16.table 15 16 927 = true := by decide +kernel

theorem ok : Run S14.sheet tables 1 K14_0_16.table 15 16 900 28 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (append (single r903) (single r904)) (append (single r905) (single r906)))) (append (append (single r907) (append (single r908) (single r909))) (append (append (single r910) (single r911)) (append (single r912) (single r913))))) (append (append (append (single r914) (append (single r915) (single r916))) (append (append (single r917) (single r918)) (append (single r919) (single r920)))) (append (append (single r921) (append (single r922) (single r923))) (append (append (single r924) (single r925)) (append (single r926) (single r927))))))

end
end SphericalDesigns.Construction.Triangle.R14_0_16.B15

import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K10_1_12
import SphericalDesigns.Gram.Sets.S10
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R10_1_12.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S10.sheet tables 1 K10_1_12.table 11 11 900 = true := by decide +kernel
theorem r901 : test S10.sheet tables 1 K10_1_12.table 11 11 901 = true := by decide +kernel
theorem r902 : test S10.sheet tables 1 K10_1_12.table 11 11 902 = true := by decide +kernel
theorem r903 : test S10.sheet tables 1 K10_1_12.table 11 11 903 = true := by decide +kernel
theorem r904 : test S10.sheet tables 1 K10_1_12.table 11 11 904 = true := by decide +kernel
theorem r905 : test S10.sheet tables 1 K10_1_12.table 11 11 905 = true := by decide +kernel
theorem r906 : test S10.sheet tables 1 K10_1_12.table 11 11 906 = true := by decide +kernel
theorem r907 : test S10.sheet tables 1 K10_1_12.table 11 11 907 = true := by decide +kernel
theorem r908 : test S10.sheet tables 1 K10_1_12.table 11 11 908 = true := by decide +kernel
theorem r909 : test S10.sheet tables 1 K10_1_12.table 11 11 909 = true := by decide +kernel
theorem r910 : test S10.sheet tables 1 K10_1_12.table 11 11 910 = true := by decide +kernel
theorem r911 : test S10.sheet tables 1 K10_1_12.table 11 11 911 = true := by decide +kernel
theorem r912 : test S10.sheet tables 1 K10_1_12.table 11 11 912 = true := by decide +kernel
theorem r913 : test S10.sheet tables 1 K10_1_12.table 11 11 913 = true := by decide +kernel
theorem r914 : test S10.sheet tables 1 K10_1_12.table 11 11 914 = true := by decide +kernel
theorem r915 : test S10.sheet tables 1 K10_1_12.table 11 11 915 = true := by decide +kernel
theorem r916 : test S10.sheet tables 1 K10_1_12.table 11 11 916 = true := by decide +kernel
theorem r917 : test S10.sheet tables 1 K10_1_12.table 11 11 917 = true := by decide +kernel
theorem r918 : test S10.sheet tables 1 K10_1_12.table 11 11 918 = true := by decide +kernel
theorem r919 : test S10.sheet tables 1 K10_1_12.table 11 11 919 = true := by decide +kernel
theorem r920 : test S10.sheet tables 1 K10_1_12.table 11 11 920 = true := by decide +kernel
theorem r921 : test S10.sheet tables 1 K10_1_12.table 11 11 921 = true := by decide +kernel
theorem r922 : test S10.sheet tables 1 K10_1_12.table 11 11 922 = true := by decide +kernel
theorem r923 : test S10.sheet tables 1 K10_1_12.table 11 11 923 = true := by decide +kernel
theorem r924 : test S10.sheet tables 1 K10_1_12.table 11 11 924 = true := by decide +kernel
theorem r925 : test S10.sheet tables 1 K10_1_12.table 11 11 925 = true := by decide +kernel
theorem r926 : test S10.sheet tables 1 K10_1_12.table 11 11 926 = true := by decide +kernel
theorem r927 : test S10.sheet tables 1 K10_1_12.table 11 11 927 = true := by decide +kernel
theorem r928 : test S10.sheet tables 1 K10_1_12.table 11 11 928 = true := by decide +kernel
theorem r929 : test S10.sheet tables 1 K10_1_12.table 11 11 929 = true := by decide +kernel

theorem ok : Run S10.sheet tables 1 K10_1_12.table 11 11 900 30 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (append (single r903) (single r904)) (append (single r905) (single r906)))) (append (append (append (single r907) (single r908)) (append (single r909) (single r910))) (append (append (single r911) (single r912)) (append (single r913) (single r914))))) (append (append (append (single r915) (append (single r916) (single r917))) (append (append (single r918) (single r919)) (append (single r920) (single r921)))) (append (append (append (single r922) (single r923)) (append (single r924) (single r925))) (append (append (single r926) (single r927)) (append (single r928) (single r929))))))

end
end SphericalDesigns.Construction.Triangle.R10_1_12.B15

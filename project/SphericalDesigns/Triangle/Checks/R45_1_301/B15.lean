import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K45_1_301
import SphericalDesigns.Gram.Sets.S45
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R45_1_301.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S45.sheet tables 3 K45_1_301.table 300 301 900 = true := by decide +kernel
theorem r901 : test S45.sheet tables 3 K45_1_301.table 300 301 901 = true := by decide +kernel
theorem r902 : test S45.sheet tables 3 K45_1_301.table 300 301 902 = true := by decide +kernel
theorem r903 : test S45.sheet tables 3 K45_1_301.table 300 301 903 = true := by decide +kernel
theorem r904 : test S45.sheet tables 3 K45_1_301.table 300 301 904 = true := by decide +kernel
theorem r905 : test S45.sheet tables 3 K45_1_301.table 300 301 905 = true := by decide +kernel
theorem r906 : test S45.sheet tables 3 K45_1_301.table 300 301 906 = true := by decide +kernel
theorem r907 : test S45.sheet tables 3 K45_1_301.table 300 301 907 = true := by decide +kernel
theorem r908 : test S45.sheet tables 3 K45_1_301.table 300 301 908 = true := by decide +kernel
theorem r909 : test S45.sheet tables 3 K45_1_301.table 300 301 909 = true := by decide +kernel
theorem r910 : test S45.sheet tables 3 K45_1_301.table 300 301 910 = true := by decide +kernel
theorem r911 : test S45.sheet tables 3 K45_1_301.table 300 301 911 = true := by decide +kernel
theorem r912 : test S45.sheet tables 3 K45_1_301.table 300 301 912 = true := by decide +kernel
theorem r913 : test S45.sheet tables 3 K45_1_301.table 300 301 913 = true := by decide +kernel
theorem r914 : test S45.sheet tables 3 K45_1_301.table 300 301 914 = true := by decide +kernel
theorem r915 : test S45.sheet tables 3 K45_1_301.table 300 301 915 = true := by decide +kernel
theorem r916 : test S45.sheet tables 3 K45_1_301.table 300 301 916 = true := by decide +kernel
theorem r917 : test S45.sheet tables 3 K45_1_301.table 300 301 917 = true := by decide +kernel
theorem r918 : test S45.sheet tables 3 K45_1_301.table 300 301 918 = true := by decide +kernel
theorem r919 : test S45.sheet tables 3 K45_1_301.table 300 301 919 = true := by decide +kernel
theorem r920 : test S45.sheet tables 3 K45_1_301.table 300 301 920 = true := by decide +kernel
theorem r921 : test S45.sheet tables 3 K45_1_301.table 300 301 921 = true := by decide +kernel
theorem r922 : test S45.sheet tables 3 K45_1_301.table 300 301 922 = true := by decide +kernel
theorem r923 : test S45.sheet tables 3 K45_1_301.table 300 301 923 = true := by decide +kernel
theorem r924 : test S45.sheet tables 3 K45_1_301.table 300 301 924 = true := by decide +kernel
theorem r925 : test S45.sheet tables 3 K45_1_301.table 300 301 925 = true := by decide +kernel
theorem r926 : test S45.sheet tables 3 K45_1_301.table 300 301 926 = true := by decide +kernel
theorem r927 : test S45.sheet tables 3 K45_1_301.table 300 301 927 = true := by decide +kernel
theorem r928 : test S45.sheet tables 3 K45_1_301.table 300 301 928 = true := by decide +kernel
theorem r929 : test S45.sheet tables 3 K45_1_301.table 300 301 929 = true := by decide +kernel

theorem ok : Run S45.sheet tables 3 K45_1_301.table 300 301 900 30 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (append (single r903) (single r904)) (append (single r905) (single r906)))) (append (append (append (single r907) (single r908)) (append (single r909) (single r910))) (append (append (single r911) (single r912)) (append (single r913) (single r914))))) (append (append (append (single r915) (append (single r916) (single r917))) (append (append (single r918) (single r919)) (append (single r920) (single r921)))) (append (append (append (single r922) (single r923)) (append (single r924) (single r925))) (append (append (single r926) (single r927)) (append (single r928) (single r929))))))

end
end SphericalDesigns.Construction.Triangle.R45_1_301.B15

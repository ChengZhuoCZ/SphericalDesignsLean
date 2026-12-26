import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K10_0_11
import SphericalDesigns.Gram.Sets.S10
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R10_0_11.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S10.sheet tables 1 K10_0_11.table 10 10 900 = true := by decide +kernel
theorem r901 : test S10.sheet tables 1 K10_0_11.table 10 10 901 = true := by decide +kernel
theorem r902 : test S10.sheet tables 1 K10_0_11.table 10 10 902 = true := by decide +kernel
theorem r903 : test S10.sheet tables 1 K10_0_11.table 10 10 903 = true := by decide +kernel
theorem r904 : test S10.sheet tables 1 K10_0_11.table 10 10 904 = true := by decide +kernel
theorem r905 : test S10.sheet tables 1 K10_0_11.table 10 10 905 = true := by decide +kernel
theorem r906 : test S10.sheet tables 1 K10_0_11.table 10 10 906 = true := by decide +kernel
theorem r907 : test S10.sheet tables 1 K10_0_11.table 10 10 907 = true := by decide +kernel
theorem r908 : test S10.sheet tables 1 K10_0_11.table 10 10 908 = true := by decide +kernel
theorem r909 : test S10.sheet tables 1 K10_0_11.table 10 10 909 = true := by decide +kernel
theorem r910 : test S10.sheet tables 1 K10_0_11.table 10 10 910 = true := by decide +kernel
theorem r911 : test S10.sheet tables 1 K10_0_11.table 10 10 911 = true := by decide +kernel
theorem r912 : test S10.sheet tables 1 K10_0_11.table 10 10 912 = true := by decide +kernel
theorem r913 : test S10.sheet tables 1 K10_0_11.table 10 10 913 = true := by decide +kernel
theorem r914 : test S10.sheet tables 1 K10_0_11.table 10 10 914 = true := by decide +kernel
theorem r915 : test S10.sheet tables 1 K10_0_11.table 10 10 915 = true := by decide +kernel
theorem r916 : test S10.sheet tables 1 K10_0_11.table 10 10 916 = true := by decide +kernel
theorem r917 : test S10.sheet tables 1 K10_0_11.table 10 10 917 = true := by decide +kernel
theorem r918 : test S10.sheet tables 1 K10_0_11.table 10 10 918 = true := by decide +kernel
theorem r919 : test S10.sheet tables 1 K10_0_11.table 10 10 919 = true := by decide +kernel
theorem r920 : test S10.sheet tables 1 K10_0_11.table 10 10 920 = true := by decide +kernel
theorem r921 : test S10.sheet tables 1 K10_0_11.table 10 10 921 = true := by decide +kernel
theorem r922 : test S10.sheet tables 1 K10_0_11.table 10 10 922 = true := by decide +kernel
theorem r923 : test S10.sheet tables 1 K10_0_11.table 10 10 923 = true := by decide +kernel
theorem r924 : test S10.sheet tables 1 K10_0_11.table 10 10 924 = true := by decide +kernel
theorem r925 : test S10.sheet tables 1 K10_0_11.table 10 10 925 = true := by decide +kernel
theorem r926 : test S10.sheet tables 1 K10_0_11.table 10 10 926 = true := by decide +kernel
theorem r927 : test S10.sheet tables 1 K10_0_11.table 10 10 927 = true := by decide +kernel
theorem r928 : test S10.sheet tables 1 K10_0_11.table 10 10 928 = true := by decide +kernel
theorem r929 : test S10.sheet tables 1 K10_0_11.table 10 10 929 = true := by decide +kernel
theorem r930 : test S10.sheet tables 1 K10_0_11.table 10 10 930 = true := by decide +kernel

theorem ok : Run S10.sheet tables 1 K10_0_11.table 10 10 900 31 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (append (single r903) (single r904)) (append (single r905) (single r906)))) (append (append (append (single r907) (single r908)) (append (single r909) (single r910))) (append (append (single r911) (single r912)) (append (single r913) (single r914))))) (append (append (append (append (single r915) (single r916)) (append (single r917) (single r918))) (append (append (single r919) (single r920)) (append (single r921) (single r922)))) (append (append (append (single r923) (single r924)) (append (single r925) (single r926))) (append (append (single r927) (single r928)) (append (single r929) (single r930))))))

end
end SphericalDesigns.Construction.Triangle.R10_0_11.B15

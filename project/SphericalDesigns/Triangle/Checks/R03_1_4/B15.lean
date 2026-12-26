import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K03_1_4
import SphericalDesigns.Gram.Sets.S03
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R03_1_4.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S03.sheet tables 0 K03_1_4.table 3 3 900 = true := by decide +kernel
theorem r901 : test S03.sheet tables 0 K03_1_4.table 3 3 901 = true := by decide +kernel
theorem r902 : test S03.sheet tables 0 K03_1_4.table 3 3 902 = true := by decide +kernel
theorem r903 : test S03.sheet tables 0 K03_1_4.table 3 3 903 = true := by decide +kernel
theorem r904 : test S03.sheet tables 0 K03_1_4.table 3 3 904 = true := by decide +kernel
theorem r905 : test S03.sheet tables 0 K03_1_4.table 3 3 905 = true := by decide +kernel
theorem r906 : test S03.sheet tables 0 K03_1_4.table 3 3 906 = true := by decide +kernel
theorem r907 : test S03.sheet tables 0 K03_1_4.table 3 3 907 = true := by decide +kernel
theorem r908 : test S03.sheet tables 0 K03_1_4.table 3 3 908 = true := by decide +kernel
theorem r909 : test S03.sheet tables 0 K03_1_4.table 3 3 909 = true := by decide +kernel
theorem r910 : test S03.sheet tables 0 K03_1_4.table 3 3 910 = true := by decide +kernel
theorem r911 : test S03.sheet tables 0 K03_1_4.table 3 3 911 = true := by decide +kernel
theorem r912 : test S03.sheet tables 0 K03_1_4.table 3 3 912 = true := by decide +kernel
theorem r913 : test S03.sheet tables 0 K03_1_4.table 3 3 913 = true := by decide +kernel
theorem r914 : test S03.sheet tables 0 K03_1_4.table 3 3 914 = true := by decide +kernel
theorem r915 : test S03.sheet tables 0 K03_1_4.table 3 3 915 = true := by decide +kernel
theorem r916 : test S03.sheet tables 0 K03_1_4.table 3 3 916 = true := by decide +kernel
theorem r917 : test S03.sheet tables 0 K03_1_4.table 3 3 917 = true := by decide +kernel
theorem r918 : test S03.sheet tables 0 K03_1_4.table 3 3 918 = true := by decide +kernel
theorem r919 : test S03.sheet tables 0 K03_1_4.table 3 3 919 = true := by decide +kernel
theorem r920 : test S03.sheet tables 0 K03_1_4.table 3 3 920 = true := by decide +kernel
theorem r921 : test S03.sheet tables 0 K03_1_4.table 3 3 921 = true := by decide +kernel
theorem r922 : test S03.sheet tables 0 K03_1_4.table 3 3 922 = true := by decide +kernel
theorem r923 : test S03.sheet tables 0 K03_1_4.table 3 3 923 = true := by decide +kernel
theorem r924 : test S03.sheet tables 0 K03_1_4.table 3 3 924 = true := by decide +kernel
theorem r925 : test S03.sheet tables 0 K03_1_4.table 3 3 925 = true := by decide +kernel
theorem r926 : test S03.sheet tables 0 K03_1_4.table 3 3 926 = true := by decide +kernel
theorem r927 : test S03.sheet tables 0 K03_1_4.table 3 3 927 = true := by decide +kernel
theorem r928 : test S03.sheet tables 0 K03_1_4.table 3 3 928 = true := by decide +kernel
theorem r929 : test S03.sheet tables 0 K03_1_4.table 3 3 929 = true := by decide +kernel
theorem r930 : test S03.sheet tables 0 K03_1_4.table 3 3 930 = true := by decide +kernel
theorem r931 : test S03.sheet tables 0 K03_1_4.table 3 3 931 = true := by decide +kernel
theorem r932 : test S03.sheet tables 0 K03_1_4.table 3 3 932 = true := by decide +kernel
theorem r933 : test S03.sheet tables 0 K03_1_4.table 3 3 933 = true := by decide +kernel

theorem ok : Run S03.sheet tables 0 K03_1_4.table 3 3 900 34 :=
  (append (append (append (append (append (single r900) (single r901)) (append (single r902) (single r903))) (append (append (single r904) (single r905)) (append (single r906) (single r907)))) (append (append (append (single r908) (single r909)) (append (single r910) (single r911))) (append (append (single r912) (single r913)) (append (single r914) (append (single r915) (single r916)))))) (append (append (append (append (single r917) (single r918)) (append (single r919) (single r920))) (append (append (single r921) (single r922)) (append (single r923) (single r924)))) (append (append (append (single r925) (single r926)) (append (single r927) (single r928))) (append (append (single r929) (single r930)) (append (single r931) (append (single r932) (single r933)))))))

end
end SphericalDesigns.Construction.Triangle.R03_1_4.B15

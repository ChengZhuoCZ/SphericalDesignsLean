import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K05_1_6
import SphericalDesigns.Gram.Sets.S05
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R05_1_6.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S05.sheet tables 0 K05_1_6.table 5 5 900 = true := by decide +kernel
theorem r901 : test S05.sheet tables 0 K05_1_6.table 5 5 901 = true := by decide +kernel
theorem r902 : test S05.sheet tables 0 K05_1_6.table 5 5 902 = true := by decide +kernel
theorem r903 : test S05.sheet tables 0 K05_1_6.table 5 5 903 = true := by decide +kernel
theorem r904 : test S05.sheet tables 0 K05_1_6.table 5 5 904 = true := by decide +kernel
theorem r905 : test S05.sheet tables 0 K05_1_6.table 5 5 905 = true := by decide +kernel
theorem r906 : test S05.sheet tables 0 K05_1_6.table 5 5 906 = true := by decide +kernel
theorem r907 : test S05.sheet tables 0 K05_1_6.table 5 5 907 = true := by decide +kernel
theorem r908 : test S05.sheet tables 0 K05_1_6.table 5 5 908 = true := by decide +kernel
theorem r909 : test S05.sheet tables 0 K05_1_6.table 5 5 909 = true := by decide +kernel
theorem r910 : test S05.sheet tables 0 K05_1_6.table 5 5 910 = true := by decide +kernel
theorem r911 : test S05.sheet tables 0 K05_1_6.table 5 5 911 = true := by decide +kernel
theorem r912 : test S05.sheet tables 0 K05_1_6.table 5 5 912 = true := by decide +kernel
theorem r913 : test S05.sheet tables 0 K05_1_6.table 5 5 913 = true := by decide +kernel
theorem r914 : test S05.sheet tables 0 K05_1_6.table 5 5 914 = true := by decide +kernel
theorem r915 : test S05.sheet tables 0 K05_1_6.table 5 5 915 = true := by decide +kernel
theorem r916 : test S05.sheet tables 0 K05_1_6.table 5 5 916 = true := by decide +kernel
theorem r917 : test S05.sheet tables 0 K05_1_6.table 5 5 917 = true := by decide +kernel
theorem r918 : test S05.sheet tables 0 K05_1_6.table 5 5 918 = true := by decide +kernel
theorem r919 : test S05.sheet tables 0 K05_1_6.table 5 5 919 = true := by decide +kernel
theorem r920 : test S05.sheet tables 0 K05_1_6.table 5 5 920 = true := by decide +kernel
theorem r921 : test S05.sheet tables 0 K05_1_6.table 5 5 921 = true := by decide +kernel
theorem r922 : test S05.sheet tables 0 K05_1_6.table 5 5 922 = true := by decide +kernel
theorem r923 : test S05.sheet tables 0 K05_1_6.table 5 5 923 = true := by decide +kernel
theorem r924 : test S05.sheet tables 0 K05_1_6.table 5 5 924 = true := by decide +kernel
theorem r925 : test S05.sheet tables 0 K05_1_6.table 5 5 925 = true := by decide +kernel
theorem r926 : test S05.sheet tables 0 K05_1_6.table 5 5 926 = true := by decide +kernel
theorem r927 : test S05.sheet tables 0 K05_1_6.table 5 5 927 = true := by decide +kernel
theorem r928 : test S05.sheet tables 0 K05_1_6.table 5 5 928 = true := by decide +kernel
theorem r929 : test S05.sheet tables 0 K05_1_6.table 5 5 929 = true := by decide +kernel
theorem r930 : test S05.sheet tables 0 K05_1_6.table 5 5 930 = true := by decide +kernel
theorem r931 : test S05.sheet tables 0 K05_1_6.table 5 5 931 = true := by decide +kernel
theorem r932 : test S05.sheet tables 0 K05_1_6.table 5 5 932 = true := by decide +kernel

theorem ok : Run S05.sheet tables 0 K05_1_6.table 5 5 900 33 :=
  (append (append (append (append (append (single r900) (single r901)) (append (single r902) (single r903))) (append (append (single r904) (single r905)) (append (single r906) (single r907)))) (append (append (append (single r908) (single r909)) (append (single r910) (single r911))) (append (append (single r912) (single r913)) (append (single r914) (single r915))))) (append (append (append (append (single r916) (single r917)) (append (single r918) (single r919))) (append (append (single r920) (single r921)) (append (single r922) (single r923)))) (append (append (append (single r924) (single r925)) (append (single r926) (single r927))) (append (append (single r928) (single r929)) (append (single r930) (append (single r931) (single r932)))))))

end
end SphericalDesigns.Construction.Triangle.R05_1_6.B15

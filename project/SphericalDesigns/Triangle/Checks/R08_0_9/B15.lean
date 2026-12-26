import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K08_0_9
import SphericalDesigns.Gram.Sets.S08
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R08_0_9.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S08.sheet tables 0 K08_0_9.table 8 8 900 = true := by decide +kernel
theorem r901 : test S08.sheet tables 0 K08_0_9.table 8 8 901 = true := by decide +kernel
theorem r902 : test S08.sheet tables 0 K08_0_9.table 8 8 902 = true := by decide +kernel
theorem r903 : test S08.sheet tables 0 K08_0_9.table 8 8 903 = true := by decide +kernel
theorem r904 : test S08.sheet tables 0 K08_0_9.table 8 8 904 = true := by decide +kernel
theorem r905 : test S08.sheet tables 0 K08_0_9.table 8 8 905 = true := by decide +kernel
theorem r906 : test S08.sheet tables 0 K08_0_9.table 8 8 906 = true := by decide +kernel
theorem r907 : test S08.sheet tables 0 K08_0_9.table 8 8 907 = true := by decide +kernel
theorem r908 : test S08.sheet tables 0 K08_0_9.table 8 8 908 = true := by decide +kernel
theorem r909 : test S08.sheet tables 0 K08_0_9.table 8 8 909 = true := by decide +kernel
theorem r910 : test S08.sheet tables 0 K08_0_9.table 8 8 910 = true := by decide +kernel
theorem r911 : test S08.sheet tables 0 K08_0_9.table 8 8 911 = true := by decide +kernel
theorem r912 : test S08.sheet tables 0 K08_0_9.table 8 8 912 = true := by decide +kernel
theorem r913 : test S08.sheet tables 0 K08_0_9.table 8 8 913 = true := by decide +kernel
theorem r914 : test S08.sheet tables 0 K08_0_9.table 8 8 914 = true := by decide +kernel
theorem r915 : test S08.sheet tables 0 K08_0_9.table 8 8 915 = true := by decide +kernel
theorem r916 : test S08.sheet tables 0 K08_0_9.table 8 8 916 = true := by decide +kernel
theorem r917 : test S08.sheet tables 0 K08_0_9.table 8 8 917 = true := by decide +kernel
theorem r918 : test S08.sheet tables 0 K08_0_9.table 8 8 918 = true := by decide +kernel
theorem r919 : test S08.sheet tables 0 K08_0_9.table 8 8 919 = true := by decide +kernel
theorem r920 : test S08.sheet tables 0 K08_0_9.table 8 8 920 = true := by decide +kernel
theorem r921 : test S08.sheet tables 0 K08_0_9.table 8 8 921 = true := by decide +kernel
theorem r922 : test S08.sheet tables 0 K08_0_9.table 8 8 922 = true := by decide +kernel
theorem r923 : test S08.sheet tables 0 K08_0_9.table 8 8 923 = true := by decide +kernel
theorem r924 : test S08.sheet tables 0 K08_0_9.table 8 8 924 = true := by decide +kernel
theorem r925 : test S08.sheet tables 0 K08_0_9.table 8 8 925 = true := by decide +kernel
theorem r926 : test S08.sheet tables 0 K08_0_9.table 8 8 926 = true := by decide +kernel
theorem r927 : test S08.sheet tables 0 K08_0_9.table 8 8 927 = true := by decide +kernel
theorem r928 : test S08.sheet tables 0 K08_0_9.table 8 8 928 = true := by decide +kernel
theorem r929 : test S08.sheet tables 0 K08_0_9.table 8 8 929 = true := by decide +kernel
theorem r930 : test S08.sheet tables 0 K08_0_9.table 8 8 930 = true := by decide +kernel
theorem r931 : test S08.sheet tables 0 K08_0_9.table 8 8 931 = true := by decide +kernel

theorem ok : Run S08.sheet tables 0 K08_0_9.table 8 8 900 32 :=
  (append (append (append (append (append (single r900) (single r901)) (append (single r902) (single r903))) (append (append (single r904) (single r905)) (append (single r906) (single r907)))) (append (append (append (single r908) (single r909)) (append (single r910) (single r911))) (append (append (single r912) (single r913)) (append (single r914) (single r915))))) (append (append (append (append (single r916) (single r917)) (append (single r918) (single r919))) (append (append (single r920) (single r921)) (append (single r922) (single r923)))) (append (append (append (single r924) (single r925)) (append (single r926) (single r927))) (append (append (single r928) (single r929)) (append (single r930) (single r931))))))

end
end SphericalDesigns.Construction.Triangle.R08_0_9.B15

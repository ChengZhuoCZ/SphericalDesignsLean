import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K16_0_23
import SphericalDesigns.Gram.Sets.S16
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R16_0_23.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S16.sheet tables 1 K16_0_23.table 22 22 900 = true := by decide +kernel
theorem r901 : test S16.sheet tables 1 K16_0_23.table 22 22 901 = true := by decide +kernel
theorem r902 : test S16.sheet tables 1 K16_0_23.table 22 22 902 = true := by decide +kernel
theorem r903 : test S16.sheet tables 1 K16_0_23.table 22 22 903 = true := by decide +kernel
theorem r904 : test S16.sheet tables 1 K16_0_23.table 22 22 904 = true := by decide +kernel
theorem r905 : test S16.sheet tables 1 K16_0_23.table 22 22 905 = true := by decide +kernel
theorem r906 : test S16.sheet tables 1 K16_0_23.table 22 22 906 = true := by decide +kernel
theorem r907 : test S16.sheet tables 1 K16_0_23.table 22 22 907 = true := by decide +kernel
theorem r908 : test S16.sheet tables 1 K16_0_23.table 22 22 908 = true := by decide +kernel
theorem r909 : test S16.sheet tables 1 K16_0_23.table 22 22 909 = true := by decide +kernel
theorem r910 : test S16.sheet tables 1 K16_0_23.table 22 22 910 = true := by decide +kernel
theorem r911 : test S16.sheet tables 1 K16_0_23.table 22 22 911 = true := by decide +kernel
theorem r912 : test S16.sheet tables 1 K16_0_23.table 22 22 912 = true := by decide +kernel
theorem r913 : test S16.sheet tables 1 K16_0_23.table 22 22 913 = true := by decide +kernel
theorem r914 : test S16.sheet tables 1 K16_0_23.table 22 22 914 = true := by decide +kernel
theorem r915 : test S16.sheet tables 1 K16_0_23.table 22 22 915 = true := by decide +kernel
theorem r916 : test S16.sheet tables 1 K16_0_23.table 22 22 916 = true := by decide +kernel
theorem r917 : test S16.sheet tables 1 K16_0_23.table 22 22 917 = true := by decide +kernel
theorem r918 : test S16.sheet tables 1 K16_0_23.table 22 22 918 = true := by decide +kernel
theorem r919 : test S16.sheet tables 1 K16_0_23.table 22 22 919 = true := by decide +kernel
theorem r920 : test S16.sheet tables 1 K16_0_23.table 22 22 920 = true := by decide +kernel
theorem r921 : test S16.sheet tables 1 K16_0_23.table 22 22 921 = true := by decide +kernel
theorem r922 : test S16.sheet tables 1 K16_0_23.table 22 22 922 = true := by decide +kernel
theorem r923 : test S16.sheet tables 1 K16_0_23.table 22 22 923 = true := by decide +kernel
theorem r924 : test S16.sheet tables 1 K16_0_23.table 22 22 924 = true := by decide +kernel

theorem ok : Run S16.sheet tables 1 K16_0_23.table 22 22 900 25 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (single r903) (append (single r904) (single r905)))) (append (append (single r906) (append (single r907) (single r908))) (append (single r909) (append (single r910) (single r911))))) (append (append (append (single r912) (append (single r913) (single r914))) (append (single r915) (append (single r916) (single r917)))) (append (append (single r918) (append (single r919) (single r920))) (append (append (single r921) (single r922)) (append (single r923) (single r924))))))

end
end SphericalDesigns.Construction.Triangle.R16_0_23.B15

import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K18_0_25
import SphericalDesigns.Gram.Sets.S18
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R18_0_25.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S18.sheet tables 1 K18_0_25.table 24 24 900 = true := by decide +kernel
theorem r901 : test S18.sheet tables 1 K18_0_25.table 24 24 901 = true := by decide +kernel
theorem r902 : test S18.sheet tables 1 K18_0_25.table 24 24 902 = true := by decide +kernel
theorem r903 : test S18.sheet tables 1 K18_0_25.table 24 24 903 = true := by decide +kernel
theorem r904 : test S18.sheet tables 1 K18_0_25.table 24 24 904 = true := by decide +kernel
theorem r905 : test S18.sheet tables 1 K18_0_25.table 24 24 905 = true := by decide +kernel
theorem r906 : test S18.sheet tables 1 K18_0_25.table 24 24 906 = true := by decide +kernel
theorem r907 : test S18.sheet tables 1 K18_0_25.table 24 24 907 = true := by decide +kernel
theorem r908 : test S18.sheet tables 1 K18_0_25.table 24 24 908 = true := by decide +kernel
theorem r909 : test S18.sheet tables 1 K18_0_25.table 24 24 909 = true := by decide +kernel
theorem r910 : test S18.sheet tables 1 K18_0_25.table 24 24 910 = true := by decide +kernel
theorem r911 : test S18.sheet tables 1 K18_0_25.table 24 24 911 = true := by decide +kernel
theorem r912 : test S18.sheet tables 1 K18_0_25.table 24 24 912 = true := by decide +kernel
theorem r913 : test S18.sheet tables 1 K18_0_25.table 24 24 913 = true := by decide +kernel
theorem r914 : test S18.sheet tables 1 K18_0_25.table 24 24 914 = true := by decide +kernel
theorem r915 : test S18.sheet tables 1 K18_0_25.table 24 24 915 = true := by decide +kernel
theorem r916 : test S18.sheet tables 1 K18_0_25.table 24 24 916 = true := by decide +kernel
theorem r917 : test S18.sheet tables 1 K18_0_25.table 24 24 917 = true := by decide +kernel
theorem r918 : test S18.sheet tables 1 K18_0_25.table 24 24 918 = true := by decide +kernel
theorem r919 : test S18.sheet tables 1 K18_0_25.table 24 24 919 = true := by decide +kernel
theorem r920 : test S18.sheet tables 1 K18_0_25.table 24 24 920 = true := by decide +kernel
theorem r921 : test S18.sheet tables 1 K18_0_25.table 24 24 921 = true := by decide +kernel
theorem r922 : test S18.sheet tables 1 K18_0_25.table 24 24 922 = true := by decide +kernel
theorem r923 : test S18.sheet tables 1 K18_0_25.table 24 24 923 = true := by decide +kernel

theorem ok : Run S18.sheet tables 1 K18_0_25.table 24 24 900 24 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (single r903) (append (single r904) (single r905)))) (append (append (single r906) (append (single r907) (single r908))) (append (single r909) (append (single r910) (single r911))))) (append (append (append (single r912) (append (single r913) (single r914))) (append (single r915) (append (single r916) (single r917)))) (append (append (single r918) (append (single r919) (single r920))) (append (single r921) (append (single r922) (single r923))))))

end
end SphericalDesigns.Construction.Triangle.R18_0_25.B15

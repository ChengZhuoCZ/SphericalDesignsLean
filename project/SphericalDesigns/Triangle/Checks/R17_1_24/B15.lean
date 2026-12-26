import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K17_1_24
import SphericalDesigns.Gram.Sets.S17
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R17_1_24.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S17.sheet tables 1 K17_1_24.table 23 23 900 = true := by decide +kernel
theorem r901 : test S17.sheet tables 1 K17_1_24.table 23 23 901 = true := by decide +kernel
theorem r902 : test S17.sheet tables 1 K17_1_24.table 23 23 902 = true := by decide +kernel
theorem r903 : test S17.sheet tables 1 K17_1_24.table 23 23 903 = true := by decide +kernel
theorem r904 : test S17.sheet tables 1 K17_1_24.table 23 23 904 = true := by decide +kernel
theorem r905 : test S17.sheet tables 1 K17_1_24.table 23 23 905 = true := by decide +kernel
theorem r906 : test S17.sheet tables 1 K17_1_24.table 23 23 906 = true := by decide +kernel
theorem r907 : test S17.sheet tables 1 K17_1_24.table 23 23 907 = true := by decide +kernel
theorem r908 : test S17.sheet tables 1 K17_1_24.table 23 23 908 = true := by decide +kernel
theorem r909 : test S17.sheet tables 1 K17_1_24.table 23 23 909 = true := by decide +kernel
theorem r910 : test S17.sheet tables 1 K17_1_24.table 23 23 910 = true := by decide +kernel
theorem r911 : test S17.sheet tables 1 K17_1_24.table 23 23 911 = true := by decide +kernel
theorem r912 : test S17.sheet tables 1 K17_1_24.table 23 23 912 = true := by decide +kernel
theorem r913 : test S17.sheet tables 1 K17_1_24.table 23 23 913 = true := by decide +kernel
theorem r914 : test S17.sheet tables 1 K17_1_24.table 23 23 914 = true := by decide +kernel
theorem r915 : test S17.sheet tables 1 K17_1_24.table 23 23 915 = true := by decide +kernel
theorem r916 : test S17.sheet tables 1 K17_1_24.table 23 23 916 = true := by decide +kernel
theorem r917 : test S17.sheet tables 1 K17_1_24.table 23 23 917 = true := by decide +kernel
theorem r918 : test S17.sheet tables 1 K17_1_24.table 23 23 918 = true := by decide +kernel
theorem r919 : test S17.sheet tables 1 K17_1_24.table 23 23 919 = true := by decide +kernel
theorem r920 : test S17.sheet tables 1 K17_1_24.table 23 23 920 = true := by decide +kernel
theorem r921 : test S17.sheet tables 1 K17_1_24.table 23 23 921 = true := by decide +kernel
theorem r922 : test S17.sheet tables 1 K17_1_24.table 23 23 922 = true := by decide +kernel
theorem r923 : test S17.sheet tables 1 K17_1_24.table 23 23 923 = true := by decide +kernel

theorem ok : Run S17.sheet tables 1 K17_1_24.table 23 23 900 24 :=
  (append (append (append (append (single r900) (append (single r901) (single r902))) (append (single r903) (append (single r904) (single r905)))) (append (append (single r906) (append (single r907) (single r908))) (append (single r909) (append (single r910) (single r911))))) (append (append (append (single r912) (append (single r913) (single r914))) (append (single r915) (append (single r916) (single r917)))) (append (append (single r918) (append (single r919) (single r920))) (append (single r921) (append (single r922) (single r923))))))

end
end SphericalDesigns.Construction.Triangle.R17_1_24.B15

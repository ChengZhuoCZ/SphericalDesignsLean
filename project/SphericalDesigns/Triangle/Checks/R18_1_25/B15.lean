import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K18_1_25
import SphericalDesigns.Gram.Sets.S18
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R18_1_25.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S18.sheet tables 1 K18_1_25.table 24 25 900 = true := by decide +kernel
theorem r901 : test S18.sheet tables 1 K18_1_25.table 24 25 901 = true := by decide +kernel
theorem r902 : test S18.sheet tables 1 K18_1_25.table 24 25 902 = true := by decide +kernel
theorem r903 : test S18.sheet tables 1 K18_1_25.table 24 25 903 = true := by decide +kernel
theorem r904 : test S18.sheet tables 1 K18_1_25.table 24 25 904 = true := by decide +kernel
theorem r905 : test S18.sheet tables 1 K18_1_25.table 24 25 905 = true := by decide +kernel
theorem r906 : test S18.sheet tables 1 K18_1_25.table 24 25 906 = true := by decide +kernel
theorem r907 : test S18.sheet tables 1 K18_1_25.table 24 25 907 = true := by decide +kernel
theorem r908 : test S18.sheet tables 1 K18_1_25.table 24 25 908 = true := by decide +kernel
theorem r909 : test S18.sheet tables 1 K18_1_25.table 24 25 909 = true := by decide +kernel
theorem r910 : test S18.sheet tables 1 K18_1_25.table 24 25 910 = true := by decide +kernel
theorem r911 : test S18.sheet tables 1 K18_1_25.table 24 25 911 = true := by decide +kernel
theorem r912 : test S18.sheet tables 1 K18_1_25.table 24 25 912 = true := by decide +kernel
theorem r913 : test S18.sheet tables 1 K18_1_25.table 24 25 913 = true := by decide +kernel
theorem r914 : test S18.sheet tables 1 K18_1_25.table 24 25 914 = true := by decide +kernel
theorem r915 : test S18.sheet tables 1 K18_1_25.table 24 25 915 = true := by decide +kernel
theorem r916 : test S18.sheet tables 1 K18_1_25.table 24 25 916 = true := by decide +kernel
theorem r917 : test S18.sheet tables 1 K18_1_25.table 24 25 917 = true := by decide +kernel
theorem r918 : test S18.sheet tables 1 K18_1_25.table 24 25 918 = true := by decide +kernel
theorem r919 : test S18.sheet tables 1 K18_1_25.table 24 25 919 = true := by decide +kernel
theorem r920 : test S18.sheet tables 1 K18_1_25.table 24 25 920 = true := by decide +kernel
theorem r921 : test S18.sheet tables 1 K18_1_25.table 24 25 921 = true := by decide +kernel
theorem r922 : test S18.sheet tables 1 K18_1_25.table 24 25 922 = true := by decide +kernel

theorem ok : Run S18.sheet tables 1 K18_1_25.table 24 25 900 23 :=
  (append (append (append (append (single r900) (single r901)) (append (single r902) (append (single r903) (single r904)))) (append (append (single r905) (append (single r906) (single r907))) (append (single r908) (append (single r909) (single r910))))) (append (append (append (single r911) (append (single r912) (single r913))) (append (single r914) (append (single r915) (single r916)))) (append (append (single r917) (append (single r918) (single r919))) (append (single r920) (append (single r921) (single r922))))))

end
end SphericalDesigns.Construction.Triangle.R18_1_25.B15

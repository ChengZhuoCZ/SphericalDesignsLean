import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K20_1_34
import SphericalDesigns.Gram.Sets.S20
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R20_1_34.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S20.sheet tables 1 K20_1_34.table 33 33 900 = true := by decide +kernel
theorem r901 : test S20.sheet tables 1 K20_1_34.table 33 33 901 = true := by decide +kernel
theorem r902 : test S20.sheet tables 1 K20_1_34.table 33 33 902 = true := by decide +kernel
theorem r903 : test S20.sheet tables 1 K20_1_34.table 33 33 903 = true := by decide +kernel
theorem r904 : test S20.sheet tables 1 K20_1_34.table 33 33 904 = true := by decide +kernel
theorem r905 : test S20.sheet tables 1 K20_1_34.table 33 33 905 = true := by decide +kernel
theorem r906 : test S20.sheet tables 1 K20_1_34.table 33 33 906 = true := by decide +kernel
theorem r907 : test S20.sheet tables 1 K20_1_34.table 33 33 907 = true := by decide +kernel
theorem r908 : test S20.sheet tables 1 K20_1_34.table 33 33 908 = true := by decide +kernel
theorem r909 : test S20.sheet tables 1 K20_1_34.table 33 33 909 = true := by decide +kernel
theorem r910 : test S20.sheet tables 1 K20_1_34.table 33 33 910 = true := by decide +kernel
theorem r911 : test S20.sheet tables 1 K20_1_34.table 33 33 911 = true := by decide +kernel
theorem r912 : test S20.sheet tables 1 K20_1_34.table 33 33 912 = true := by decide +kernel
theorem r913 : test S20.sheet tables 1 K20_1_34.table 33 33 913 = true := by decide +kernel
theorem r914 : test S20.sheet tables 1 K20_1_34.table 33 33 914 = true := by decide +kernel
theorem r915 : test S20.sheet tables 1 K20_1_34.table 33 33 915 = true := by decide +kernel
theorem r916 : test S20.sheet tables 1 K20_1_34.table 33 33 916 = true := by decide +kernel
theorem r917 : test S20.sheet tables 1 K20_1_34.table 33 33 917 = true := by decide +kernel
theorem r918 : test S20.sheet tables 1 K20_1_34.table 33 33 918 = true := by decide +kernel

theorem ok : Run S20.sheet tables 1 K20_1_34.table 33 33 900 19 :=
  (append (append (append (append (single r900) (single r901)) (append (single r902) (single r903))) (append (append (single r904) (single r905)) (append (single r906) (append (single r907) (single r908))))) (append (append (append (single r909) (single r910)) (append (single r911) (append (single r912) (single r913)))) (append (append (single r914) (single r915)) (append (single r916) (append (single r917) (single r918))))))

end
end SphericalDesigns.Construction.Triangle.R20_1_34.B15

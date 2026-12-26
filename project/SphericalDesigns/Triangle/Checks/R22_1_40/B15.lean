import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K22_1_40
import SphericalDesigns.Gram.Sets.S22
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R22_1_40.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S22.sheet tables 1 K22_1_40.table 39 39 900 = true := by decide +kernel
theorem r901 : test S22.sheet tables 1 K22_1_40.table 39 39 901 = true := by decide +kernel
theorem r902 : test S22.sheet tables 1 K22_1_40.table 39 39 902 = true := by decide +kernel
theorem r903 : test S22.sheet tables 1 K22_1_40.table 39 39 903 = true := by decide +kernel
theorem r904 : test S22.sheet tables 1 K22_1_40.table 39 39 904 = true := by decide +kernel
theorem r905 : test S22.sheet tables 1 K22_1_40.table 39 39 905 = true := by decide +kernel
theorem r906 : test S22.sheet tables 1 K22_1_40.table 39 39 906 = true := by decide +kernel
theorem r907 : test S22.sheet tables 1 K22_1_40.table 39 39 907 = true := by decide +kernel
theorem r908 : test S22.sheet tables 1 K22_1_40.table 39 39 908 = true := by decide +kernel
theorem r909 : test S22.sheet tables 1 K22_1_40.table 39 39 909 = true := by decide +kernel
theorem r910 : test S22.sheet tables 1 K22_1_40.table 39 39 910 = true := by decide +kernel
theorem r911 : test S22.sheet tables 1 K22_1_40.table 39 39 911 = true := by decide +kernel
theorem r912 : test S22.sheet tables 1 K22_1_40.table 39 39 912 = true := by decide +kernel
theorem r913 : test S22.sheet tables 1 K22_1_40.table 39 39 913 = true := by decide +kernel
theorem r914 : test S22.sheet tables 1 K22_1_40.table 39 39 914 = true := by decide +kernel
theorem r915 : test S22.sheet tables 1 K22_1_40.table 39 39 915 = true := by decide +kernel

theorem ok : Run S22.sheet tables 1 K22_1_40.table 39 39 900 16 :=
  (append (append (append (append (single r900) (single r901)) (append (single r902) (single r903))) (append (append (single r904) (single r905)) (append (single r906) (single r907)))) (append (append (append (single r908) (single r909)) (append (single r910) (single r911))) (append (append (single r912) (single r913)) (append (single r914) (single r915)))))

end
end SphericalDesigns.Construction.Triangle.R22_1_40.B15

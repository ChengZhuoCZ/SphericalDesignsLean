import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K23_0_41
import SphericalDesigns.Gram.Sets.S23
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R23_0_41.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S23.sheet tables 1 K23_0_41.table 40 40 900 = true := by decide +kernel
theorem r901 : test S23.sheet tables 1 K23_0_41.table 40 40 901 = true := by decide +kernel
theorem r902 : test S23.sheet tables 1 K23_0_41.table 40 40 902 = true := by decide +kernel
theorem r903 : test S23.sheet tables 1 K23_0_41.table 40 40 903 = true := by decide +kernel
theorem r904 : test S23.sheet tables 1 K23_0_41.table 40 40 904 = true := by decide +kernel
theorem r905 : test S23.sheet tables 1 K23_0_41.table 40 40 905 = true := by decide +kernel
theorem r906 : test S23.sheet tables 1 K23_0_41.table 40 40 906 = true := by decide +kernel
theorem r907 : test S23.sheet tables 1 K23_0_41.table 40 40 907 = true := by decide +kernel
theorem r908 : test S23.sheet tables 1 K23_0_41.table 40 40 908 = true := by decide +kernel
theorem r909 : test S23.sheet tables 1 K23_0_41.table 40 40 909 = true := by decide +kernel
theorem r910 : test S23.sheet tables 1 K23_0_41.table 40 40 910 = true := by decide +kernel
theorem r911 : test S23.sheet tables 1 K23_0_41.table 40 40 911 = true := by decide +kernel
theorem r912 : test S23.sheet tables 1 K23_0_41.table 40 40 912 = true := by decide +kernel
theorem r913 : test S23.sheet tables 1 K23_0_41.table 40 40 913 = true := by decide +kernel
theorem r914 : test S23.sheet tables 1 K23_0_41.table 40 40 914 = true := by decide +kernel
theorem r915 : test S23.sheet tables 1 K23_0_41.table 40 40 915 = true := by decide +kernel

theorem ok : Run S23.sheet tables 1 K23_0_41.table 40 40 900 16 :=
  (append (append (append (append (single r900) (single r901)) (append (single r902) (single r903))) (append (append (single r904) (single r905)) (append (single r906) (single r907)))) (append (append (append (single r908) (single r909)) (append (single r910) (single r911))) (append (append (single r912) (single r913)) (append (single r914) (single r915)))))

end
end SphericalDesigns.Construction.Triangle.R23_0_41.B15

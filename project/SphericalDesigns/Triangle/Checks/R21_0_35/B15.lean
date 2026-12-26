import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K21_0_35
import SphericalDesigns.Gram.Sets.S21
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R21_0_35.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S21.sheet tables 1 K21_0_35.table 34 34 900 = true := by decide +kernel
theorem r901 : test S21.sheet tables 1 K21_0_35.table 34 34 901 = true := by decide +kernel
theorem r902 : test S21.sheet tables 1 K21_0_35.table 34 34 902 = true := by decide +kernel
theorem r903 : test S21.sheet tables 1 K21_0_35.table 34 34 903 = true := by decide +kernel
theorem r904 : test S21.sheet tables 1 K21_0_35.table 34 34 904 = true := by decide +kernel
theorem r905 : test S21.sheet tables 1 K21_0_35.table 34 34 905 = true := by decide +kernel
theorem r906 : test S21.sheet tables 1 K21_0_35.table 34 34 906 = true := by decide +kernel
theorem r907 : test S21.sheet tables 1 K21_0_35.table 34 34 907 = true := by decide +kernel
theorem r908 : test S21.sheet tables 1 K21_0_35.table 34 34 908 = true := by decide +kernel
theorem r909 : test S21.sheet tables 1 K21_0_35.table 34 34 909 = true := by decide +kernel
theorem r910 : test S21.sheet tables 1 K21_0_35.table 34 34 910 = true := by decide +kernel
theorem r911 : test S21.sheet tables 1 K21_0_35.table 34 34 911 = true := by decide +kernel
theorem r912 : test S21.sheet tables 1 K21_0_35.table 34 34 912 = true := by decide +kernel
theorem r913 : test S21.sheet tables 1 K21_0_35.table 34 34 913 = true := by decide +kernel
theorem r914 : test S21.sheet tables 1 K21_0_35.table 34 34 914 = true := by decide +kernel
theorem r915 : test S21.sheet tables 1 K21_0_35.table 34 34 915 = true := by decide +kernel
theorem r916 : test S21.sheet tables 1 K21_0_35.table 34 34 916 = true := by decide +kernel
theorem r917 : test S21.sheet tables 1 K21_0_35.table 34 34 917 = true := by decide +kernel
theorem r918 : test S21.sheet tables 1 K21_0_35.table 34 34 918 = true := by decide +kernel

theorem ok : Run S21.sheet tables 1 K21_0_35.table 34 34 900 19 :=
  (append (append (append (append (single r900) (single r901)) (append (single r902) (single r903))) (append (append (single r904) (single r905)) (append (single r906) (append (single r907) (single r908))))) (append (append (append (single r909) (single r910)) (append (single r911) (append (single r912) (single r913)))) (append (append (single r914) (single r915)) (append (single r916) (append (single r917) (single r918))))))

end
end SphericalDesigns.Construction.Triangle.R21_0_35.B15

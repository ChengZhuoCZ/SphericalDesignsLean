import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K19_0_33
import SphericalDesigns.Gram.Sets.S19
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R19_0_33.B15
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r900 : test S19.sheet tables 1 K19_0_33.table 32 32 900 = true := by decide +kernel
theorem r901 : test S19.sheet tables 1 K19_0_33.table 32 32 901 = true := by decide +kernel
theorem r902 : test S19.sheet tables 1 K19_0_33.table 32 32 902 = true := by decide +kernel
theorem r903 : test S19.sheet tables 1 K19_0_33.table 32 32 903 = true := by decide +kernel
theorem r904 : test S19.sheet tables 1 K19_0_33.table 32 32 904 = true := by decide +kernel
theorem r905 : test S19.sheet tables 1 K19_0_33.table 32 32 905 = true := by decide +kernel
theorem r906 : test S19.sheet tables 1 K19_0_33.table 32 32 906 = true := by decide +kernel
theorem r907 : test S19.sheet tables 1 K19_0_33.table 32 32 907 = true := by decide +kernel
theorem r908 : test S19.sheet tables 1 K19_0_33.table 32 32 908 = true := by decide +kernel
theorem r909 : test S19.sheet tables 1 K19_0_33.table 32 32 909 = true := by decide +kernel
theorem r910 : test S19.sheet tables 1 K19_0_33.table 32 32 910 = true := by decide +kernel
theorem r911 : test S19.sheet tables 1 K19_0_33.table 32 32 911 = true := by decide +kernel
theorem r912 : test S19.sheet tables 1 K19_0_33.table 32 32 912 = true := by decide +kernel
theorem r913 : test S19.sheet tables 1 K19_0_33.table 32 32 913 = true := by decide +kernel
theorem r914 : test S19.sheet tables 1 K19_0_33.table 32 32 914 = true := by decide +kernel
theorem r915 : test S19.sheet tables 1 K19_0_33.table 32 32 915 = true := by decide +kernel
theorem r916 : test S19.sheet tables 1 K19_0_33.table 32 32 916 = true := by decide +kernel
theorem r917 : test S19.sheet tables 1 K19_0_33.table 32 32 917 = true := by decide +kernel
theorem r918 : test S19.sheet tables 1 K19_0_33.table 32 32 918 = true := by decide +kernel
theorem r919 : test S19.sheet tables 1 K19_0_33.table 32 32 919 = true := by decide +kernel

theorem ok : Run S19.sheet tables 1 K19_0_33.table 32 32 900 20 :=
  (append (append (append (append (single r900) (single r901)) (append (single r902) (append (single r903) (single r904)))) (append (append (single r905) (single r906)) (append (single r907) (append (single r908) (single r909))))) (append (append (append (single r910) (single r911)) (append (single r912) (append (single r913) (single r914)))) (append (append (single r915) (single r916)) (append (single r917) (append (single r918) (single r919))))))

end
end SphericalDesigns.Construction.Triangle.R19_0_33.B15

import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K35_0_153
import SphericalDesigns.Gram.Sets.S35
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R35_0_153.B14
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r840 : test S35.sheet tables 2 K35_0_153.table 152 146 840 = true := by decide +kernel
theorem r841 : test S35.sheet tables 2 K35_0_153.table 152 146 841 = true := by decide +kernel
theorem r842 : test S35.sheet tables 2 K35_0_153.table 152 146 842 = true := by decide +kernel
theorem r843 : test S35.sheet tables 2 K35_0_153.table 152 146 843 = true := by decide +kernel
theorem r844 : test S35.sheet tables 2 K35_0_153.table 152 146 844 = true := by decide +kernel
theorem r845 : test S35.sheet tables 2 K35_0_153.table 152 146 845 = true := by decide +kernel
theorem r846 : test S35.sheet tables 2 K35_0_153.table 152 146 846 = true := by decide +kernel
theorem r847 : test S35.sheet tables 2 K35_0_153.table 152 146 847 = true := by decide +kernel
theorem r848 : test S35.sheet tables 2 K35_0_153.table 152 146 848 = true := by decide +kernel
theorem r849 : test S35.sheet tables 2 K35_0_153.table 152 146 849 = true := by decide +kernel
theorem r850 : test S35.sheet tables 2 K35_0_153.table 152 146 850 = true := by decide +kernel
theorem r851 : test S35.sheet tables 2 K35_0_153.table 152 146 851 = true := by decide +kernel
theorem r852 : test S35.sheet tables 2 K35_0_153.table 152 146 852 = true := by decide +kernel
theorem r853 : test S35.sheet tables 2 K35_0_153.table 152 146 853 = true := by decide +kernel
theorem r854 : test S35.sheet tables 2 K35_0_153.table 152 146 854 = true := by decide +kernel
theorem r855 : test S35.sheet tables 2 K35_0_153.table 152 146 855 = true := by decide +kernel
theorem r856 : test S35.sheet tables 2 K35_0_153.table 152 146 856 = true := by decide +kernel
theorem r857 : test S35.sheet tables 2 K35_0_153.table 152 146 857 = true := by decide +kernel
theorem r858 : test S35.sheet tables 2 K35_0_153.table 152 146 858 = true := by decide +kernel
theorem r859 : test S35.sheet tables 2 K35_0_153.table 152 146 859 = true := by decide +kernel
theorem r860 : test S35.sheet tables 2 K35_0_153.table 152 146 860 = true := by decide +kernel
theorem r861 : test S35.sheet tables 2 K35_0_153.table 152 146 861 = true := by decide +kernel
theorem r862 : test S35.sheet tables 2 K35_0_153.table 152 146 862 = true := by decide +kernel

theorem ok : Run S35.sheet tables 2 K35_0_153.table 152 146 840 23 :=
  (append (append (append (append (single r840) (single r841)) (append (single r842) (append (single r843) (single r844)))) (append (append (single r845) (append (single r846) (single r847))) (append (single r848) (append (single r849) (single r850))))) (append (append (append (single r851) (append (single r852) (single r853))) (append (single r854) (append (single r855) (single r856)))) (append (append (single r857) (append (single r858) (single r859))) (append (single r860) (append (single r861) (single r862))))))

end
end SphericalDesigns.Construction.Triangle.R35_0_153.B14

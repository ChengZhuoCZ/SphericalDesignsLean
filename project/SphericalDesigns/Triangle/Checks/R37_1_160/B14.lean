import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K37_1_160
import SphericalDesigns.Gram.Sets.S37
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R37_1_160.B14
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r840 : test S37.sheet tables 2 K37_1_160.table 159 159 840 = true := by decide +kernel
theorem r841 : test S37.sheet tables 2 K37_1_160.table 159 159 841 = true := by decide +kernel
theorem r842 : test S37.sheet tables 2 K37_1_160.table 159 159 842 = true := by decide +kernel
theorem r843 : test S37.sheet tables 2 K37_1_160.table 159 159 843 = true := by decide +kernel
theorem r844 : test S37.sheet tables 2 K37_1_160.table 159 159 844 = true := by decide +kernel
theorem r845 : test S37.sheet tables 2 K37_1_160.table 159 159 845 = true := by decide +kernel
theorem r846 : test S37.sheet tables 2 K37_1_160.table 159 159 846 = true := by decide +kernel
theorem r847 : test S37.sheet tables 2 K37_1_160.table 159 159 847 = true := by decide +kernel
theorem r848 : test S37.sheet tables 2 K37_1_160.table 159 159 848 = true := by decide +kernel
theorem r849 : test S37.sheet tables 2 K37_1_160.table 159 159 849 = true := by decide +kernel
theorem r850 : test S37.sheet tables 2 K37_1_160.table 159 159 850 = true := by decide +kernel
theorem r851 : test S37.sheet tables 2 K37_1_160.table 159 159 851 = true := by decide +kernel
theorem r852 : test S37.sheet tables 2 K37_1_160.table 159 159 852 = true := by decide +kernel
theorem r853 : test S37.sheet tables 2 K37_1_160.table 159 159 853 = true := by decide +kernel
theorem r854 : test S37.sheet tables 2 K37_1_160.table 159 159 854 = true := by decide +kernel
theorem r855 : test S37.sheet tables 2 K37_1_160.table 159 159 855 = true := by decide +kernel

theorem ok : Run S37.sheet tables 2 K37_1_160.table 159 159 840 16 :=
  (append (append (append (append (single r840) (single r841)) (append (single r842) (single r843))) (append (append (single r844) (single r845)) (append (single r846) (single r847)))) (append (append (append (single r848) (single r849)) (append (single r850) (single r851))) (append (append (single r852) (single r853)) (append (single r854) (single r855)))))

end
end SphericalDesigns.Construction.Triangle.R37_1_160.B14

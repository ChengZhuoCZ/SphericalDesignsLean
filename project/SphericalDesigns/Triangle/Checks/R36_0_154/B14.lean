import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K36_0_154
import SphericalDesigns.Gram.Sets.S36
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R36_0_154.B14
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r840 : test S36.sheet tables 2 K36_0_154.table 153 154 840 = true := by decide +kernel
theorem r841 : test S36.sheet tables 2 K36_0_154.table 153 154 841 = true := by decide +kernel
theorem r842 : test S36.sheet tables 2 K36_0_154.table 153 154 842 = true := by decide +kernel
theorem r843 : test S36.sheet tables 2 K36_0_154.table 153 154 843 = true := by decide +kernel
theorem r844 : test S36.sheet tables 2 K36_0_154.table 153 154 844 = true := by decide +kernel
theorem r845 : test S36.sheet tables 2 K36_0_154.table 153 154 845 = true := by decide +kernel
theorem r846 : test S36.sheet tables 2 K36_0_154.table 153 154 846 = true := by decide +kernel
theorem r847 : test S36.sheet tables 2 K36_0_154.table 153 154 847 = true := by decide +kernel
theorem r848 : test S36.sheet tables 2 K36_0_154.table 153 154 848 = true := by decide +kernel
theorem r849 : test S36.sheet tables 2 K36_0_154.table 153 154 849 = true := by decide +kernel
theorem r850 : test S36.sheet tables 2 K36_0_154.table 153 154 850 = true := by decide +kernel
theorem r851 : test S36.sheet tables 2 K36_0_154.table 153 154 851 = true := by decide +kernel
theorem r852 : test S36.sheet tables 2 K36_0_154.table 153 154 852 = true := by decide +kernel
theorem r853 : test S36.sheet tables 2 K36_0_154.table 153 154 853 = true := by decide +kernel
theorem r854 : test S36.sheet tables 2 K36_0_154.table 153 154 854 = true := by decide +kernel
theorem r855 : test S36.sheet tables 2 K36_0_154.table 153 154 855 = true := by decide +kernel
theorem r856 : test S36.sheet tables 2 K36_0_154.table 153 154 856 = true := by decide +kernel
theorem r857 : test S36.sheet tables 2 K36_0_154.table 153 154 857 = true := by decide +kernel
theorem r858 : test S36.sheet tables 2 K36_0_154.table 153 154 858 = true := by decide +kernel

theorem ok : Run S36.sheet tables 2 K36_0_154.table 153 154 840 19 :=
  (append (append (append (append (single r840) (single r841)) (append (single r842) (single r843))) (append (append (single r844) (single r845)) (append (single r846) (append (single r847) (single r848))))) (append (append (append (single r849) (single r850)) (append (single r851) (append (single r852) (single r853)))) (append (append (single r854) (single r855)) (append (single r856) (append (single r857) (single r858))))))

end
end SphericalDesigns.Construction.Triangle.R36_0_154.B14

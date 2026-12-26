import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K38_1_167
import SphericalDesigns.Gram.Sets.S38
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R38_1_167.B14
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r840 : test S38.sheet tables 2 K38_1_167.table 166 167 840 = true := by decide +kernel
theorem r841 : test S38.sheet tables 2 K38_1_167.table 166 167 841 = true := by decide +kernel
theorem r842 : test S38.sheet tables 2 K38_1_167.table 166 167 842 = true := by decide +kernel
theorem r843 : test S38.sheet tables 2 K38_1_167.table 166 167 843 = true := by decide +kernel
theorem r844 : test S38.sheet tables 2 K38_1_167.table 166 167 844 = true := by decide +kernel
theorem r845 : test S38.sheet tables 2 K38_1_167.table 166 167 845 = true := by decide +kernel
theorem r846 : test S38.sheet tables 2 K38_1_167.table 166 167 846 = true := by decide +kernel
theorem r847 : test S38.sheet tables 2 K38_1_167.table 166 167 847 = true := by decide +kernel
theorem r848 : test S38.sheet tables 2 K38_1_167.table 166 167 848 = true := by decide +kernel
theorem r849 : test S38.sheet tables 2 K38_1_167.table 166 167 849 = true := by decide +kernel
theorem r850 : test S38.sheet tables 2 K38_1_167.table 166 167 850 = true := by decide +kernel
theorem r851 : test S38.sheet tables 2 K38_1_167.table 166 167 851 = true := by decide +kernel

theorem ok : Run S38.sheet tables 2 K38_1_167.table 166 167 840 12 :=
  (append (append (append (single r840) (append (single r841) (single r842))) (append (single r843) (append (single r844) (single r845)))) (append (append (single r846) (append (single r847) (single r848))) (append (single r849) (append (single r850) (single r851)))))

end
end SphericalDesigns.Construction.Triangle.R38_1_167.B14

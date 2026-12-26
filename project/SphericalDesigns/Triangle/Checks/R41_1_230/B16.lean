import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K41_1_230
import SphericalDesigns.Gram.Sets.S41
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R41_1_230.B16
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r960 : test S41.sheet tables 3 K41_1_230.table 229 207 960 = true := by decide +kernel
theorem r961 : test S41.sheet tables 3 K41_1_230.table 229 207 961 = true := by decide +kernel
theorem r962 : test S41.sheet tables 3 K41_1_230.table 229 207 962 = true := by decide +kernel
theorem r963 : test S41.sheet tables 3 K41_1_230.table 229 207 963 = true := by decide +kernel
theorem r964 : test S41.sheet tables 3 K41_1_230.table 229 207 964 = true := by decide +kernel
theorem r965 : test S41.sheet tables 3 K41_1_230.table 229 207 965 = true := by decide +kernel
theorem r966 : test S41.sheet tables 3 K41_1_230.table 229 207 966 = true := by decide +kernel
theorem r967 : test S41.sheet tables 3 K41_1_230.table 229 207 967 = true := by decide +kernel
theorem r968 : test S41.sheet tables 3 K41_1_230.table 229 207 968 = true := by decide +kernel
theorem r969 : test S41.sheet tables 3 K41_1_230.table 229 207 969 = true := by decide +kernel
theorem r970 : test S41.sheet tables 3 K41_1_230.table 229 207 970 = true := by decide +kernel
theorem r971 : test S41.sheet tables 3 K41_1_230.table 229 207 971 = true := by decide +kernel
theorem r972 : test S41.sheet tables 3 K41_1_230.table 229 207 972 = true := by decide +kernel
theorem r973 : test S41.sheet tables 3 K41_1_230.table 229 207 973 = true := by decide +kernel
theorem r974 : test S41.sheet tables 3 K41_1_230.table 229 207 974 = true := by decide +kernel
theorem r975 : test S41.sheet tables 3 K41_1_230.table 229 207 975 = true := by decide +kernel
theorem r976 : test S41.sheet tables 3 K41_1_230.table 229 207 976 = true := by decide +kernel

theorem ok : Run S41.sheet tables 3 K41_1_230.table 229 207 960 17 :=
  (append (append (append (append (single r960) (single r961)) (append (single r962) (single r963))) (append (append (single r964) (single r965)) (append (single r966) (single r967)))) (append (append (append (single r968) (single r969)) (append (single r970) (single r971))) (append (append (single r972) (single r973)) (append (single r974) (append (single r975) (single r976))))))

end
end SphericalDesigns.Construction.Triangle.R41_1_230.B16

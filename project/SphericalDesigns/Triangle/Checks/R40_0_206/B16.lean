import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K40_0_206
import SphericalDesigns.Gram.Sets.S40
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R40_0_206.B16
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r960 : test S40.sheet tables 3 K40_0_206.table 205 190 960 = true := by decide +kernel
theorem r961 : test S40.sheet tables 3 K40_0_206.table 205 190 961 = true := by decide +kernel
theorem r962 : test S40.sheet tables 3 K40_0_206.table 205 190 962 = true := by decide +kernel
theorem r963 : test S40.sheet tables 3 K40_0_206.table 205 190 963 = true := by decide +kernel
theorem r964 : test S40.sheet tables 3 K40_0_206.table 205 190 964 = true := by decide +kernel
theorem r965 : test S40.sheet tables 3 K40_0_206.table 205 190 965 = true := by decide +kernel
theorem r966 : test S40.sheet tables 3 K40_0_206.table 205 190 966 = true := by decide +kernel
theorem r967 : test S40.sheet tables 3 K40_0_206.table 205 190 967 = true := by decide +kernel
theorem r968 : test S40.sheet tables 3 K40_0_206.table 205 190 968 = true := by decide +kernel
theorem r969 : test S40.sheet tables 3 K40_0_206.table 205 190 969 = true := by decide +kernel
theorem r970 : test S40.sheet tables 3 K40_0_206.table 205 190 970 = true := by decide +kernel
theorem r971 : test S40.sheet tables 3 K40_0_206.table 205 190 971 = true := by decide +kernel
theorem r972 : test S40.sheet tables 3 K40_0_206.table 205 190 972 = true := by decide +kernel
theorem r973 : test S40.sheet tables 3 K40_0_206.table 205 190 973 = true := by decide +kernel
theorem r974 : test S40.sheet tables 3 K40_0_206.table 205 190 974 = true := by decide +kernel
theorem r975 : test S40.sheet tables 3 K40_0_206.table 205 190 975 = true := by decide +kernel
theorem r976 : test S40.sheet tables 3 K40_0_206.table 205 190 976 = true := by decide +kernel
theorem r977 : test S40.sheet tables 3 K40_0_206.table 205 190 977 = true := by decide +kernel
theorem r978 : test S40.sheet tables 3 K40_0_206.table 205 190 978 = true := by decide +kernel
theorem r979 : test S40.sheet tables 3 K40_0_206.table 205 190 979 = true := by decide +kernel
theorem r980 : test S40.sheet tables 3 K40_0_206.table 205 190 980 = true := by decide +kernel
theorem r981 : test S40.sheet tables 3 K40_0_206.table 205 190 981 = true := by decide +kernel
theorem r982 : test S40.sheet tables 3 K40_0_206.table 205 190 982 = true := by decide +kernel
theorem r983 : test S40.sheet tables 3 K40_0_206.table 205 190 983 = true := by decide +kernel
theorem r984 : test S40.sheet tables 3 K40_0_206.table 205 190 984 = true := by decide +kernel
theorem r985 : test S40.sheet tables 3 K40_0_206.table 205 190 985 = true := by decide +kernel

theorem ok : Run S40.sheet tables 3 K40_0_206.table 205 190 960 26 :=
  (append (append (append (append (single r960) (append (single r961) (single r962))) (append (single r963) (append (single r964) (single r965)))) (append (append (single r966) (append (single r967) (single r968))) (append (append (single r969) (single r970)) (append (single r971) (single r972))))) (append (append (append (single r973) (append (single r974) (single r975))) (append (single r976) (append (single r977) (single r978)))) (append (append (single r979) (append (single r980) (single r981))) (append (append (single r982) (single r983)) (append (single r984) (single r985))))))

end
end SphericalDesigns.Construction.Triangle.R40_0_206.B16

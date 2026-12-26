import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K40_1_191
import SphericalDesigns.Gram.Sets.S40
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R40_1_191.B16
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r960 : test S40.sheet tables 3 K40_1_191.table 190 191 960 = true := by decide +kernel
theorem r961 : test S40.sheet tables 3 K40_1_191.table 190 191 961 = true := by decide +kernel
theorem r962 : test S40.sheet tables 3 K40_1_191.table 190 191 962 = true := by decide +kernel
theorem r963 : test S40.sheet tables 3 K40_1_191.table 190 191 963 = true := by decide +kernel
theorem r964 : test S40.sheet tables 3 K40_1_191.table 190 191 964 = true := by decide +kernel
theorem r965 : test S40.sheet tables 3 K40_1_191.table 190 191 965 = true := by decide +kernel
theorem r966 : test S40.sheet tables 3 K40_1_191.table 190 191 966 = true := by decide +kernel
theorem r967 : test S40.sheet tables 3 K40_1_191.table 190 191 967 = true := by decide +kernel
theorem r968 : test S40.sheet tables 3 K40_1_191.table 190 191 968 = true := by decide +kernel
theorem r969 : test S40.sheet tables 3 K40_1_191.table 190 191 969 = true := by decide +kernel
theorem r970 : test S40.sheet tables 3 K40_1_191.table 190 191 970 = true := by decide +kernel
theorem r971 : test S40.sheet tables 3 K40_1_191.table 190 191 971 = true := by decide +kernel
theorem r972 : test S40.sheet tables 3 K40_1_191.table 190 191 972 = true := by decide +kernel
theorem r973 : test S40.sheet tables 3 K40_1_191.table 190 191 973 = true := by decide +kernel
theorem r974 : test S40.sheet tables 3 K40_1_191.table 190 191 974 = true := by decide +kernel
theorem r975 : test S40.sheet tables 3 K40_1_191.table 190 191 975 = true := by decide +kernel
theorem r976 : test S40.sheet tables 3 K40_1_191.table 190 191 976 = true := by decide +kernel
theorem r977 : test S40.sheet tables 3 K40_1_191.table 190 191 977 = true := by decide +kernel
theorem r978 : test S40.sheet tables 3 K40_1_191.table 190 191 978 = true := by decide +kernel
theorem r979 : test S40.sheet tables 3 K40_1_191.table 190 191 979 = true := by decide +kernel
theorem r980 : test S40.sheet tables 3 K40_1_191.table 190 191 980 = true := by decide +kernel
theorem r981 : test S40.sheet tables 3 K40_1_191.table 190 191 981 = true := by decide +kernel
theorem r982 : test S40.sheet tables 3 K40_1_191.table 190 191 982 = true := by decide +kernel
theorem r983 : test S40.sheet tables 3 K40_1_191.table 190 191 983 = true := by decide +kernel
theorem r984 : test S40.sheet tables 3 K40_1_191.table 190 191 984 = true := by decide +kernel

theorem ok : Run S40.sheet tables 3 K40_1_191.table 190 191 960 25 :=
  (append (append (append (append (single r960) (append (single r961) (single r962))) (append (single r963) (append (single r964) (single r965)))) (append (append (single r966) (append (single r967) (single r968))) (append (single r969) (append (single r970) (single r971))))) (append (append (append (single r972) (append (single r973) (single r974))) (append (single r975) (append (single r976) (single r977)))) (append (append (single r978) (append (single r979) (single r980))) (append (append (single r981) (single r982)) (append (single r983) (single r984))))))

end
end SphericalDesigns.Construction.Triangle.R40_1_191.B16

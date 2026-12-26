import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K41_0_207
import SphericalDesigns.Gram.Sets.S41
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R41_0_207.B16
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r960 : test S41.sheet tables 3 K41_0_207.table 206 206 960 = true := by decide +kernel
theorem r961 : test S41.sheet tables 3 K41_0_207.table 206 206 961 = true := by decide +kernel
theorem r962 : test S41.sheet tables 3 K41_0_207.table 206 206 962 = true := by decide +kernel
theorem r963 : test S41.sheet tables 3 K41_0_207.table 206 206 963 = true := by decide +kernel
theorem r964 : test S41.sheet tables 3 K41_0_207.table 206 206 964 = true := by decide +kernel
theorem r965 : test S41.sheet tables 3 K41_0_207.table 206 206 965 = true := by decide +kernel
theorem r966 : test S41.sheet tables 3 K41_0_207.table 206 206 966 = true := by decide +kernel
theorem r967 : test S41.sheet tables 3 K41_0_207.table 206 206 967 = true := by decide +kernel
theorem r968 : test S41.sheet tables 3 K41_0_207.table 206 206 968 = true := by decide +kernel
theorem r969 : test S41.sheet tables 3 K41_0_207.table 206 206 969 = true := by decide +kernel
theorem r970 : test S41.sheet tables 3 K41_0_207.table 206 206 970 = true := by decide +kernel
theorem r971 : test S41.sheet tables 3 K41_0_207.table 206 206 971 = true := by decide +kernel
theorem r972 : test S41.sheet tables 3 K41_0_207.table 206 206 972 = true := by decide +kernel
theorem r973 : test S41.sheet tables 3 K41_0_207.table 206 206 973 = true := by decide +kernel
theorem r974 : test S41.sheet tables 3 K41_0_207.table 206 206 974 = true := by decide +kernel
theorem r975 : test S41.sheet tables 3 K41_0_207.table 206 206 975 = true := by decide +kernel
theorem r976 : test S41.sheet tables 3 K41_0_207.table 206 206 976 = true := by decide +kernel
theorem r977 : test S41.sheet tables 3 K41_0_207.table 206 206 977 = true := by decide +kernel

theorem ok : Run S41.sheet tables 3 K41_0_207.table 206 206 960 18 :=
  (append (append (append (append (single r960) (single r961)) (append (single r962) (single r963))) (append (append (single r964) (single r965)) (append (single r966) (append (single r967) (single r968))))) (append (append (append (single r969) (single r970)) (append (single r971) (single r972))) (append (append (single r973) (single r974)) (append (single r975) (append (single r976) (single r977))))))

end
end SphericalDesigns.Construction.Triangle.R41_0_207.B16

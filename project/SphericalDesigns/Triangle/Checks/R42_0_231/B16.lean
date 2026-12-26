import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K42_0_231
import SphericalDesigns.Gram.Sets.S42
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R42_0_231.B16
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r960 : test S42.sheet tables 3 K42_0_231.table 230 230 960 = true := by decide +kernel
theorem r961 : test S42.sheet tables 3 K42_0_231.table 230 230 961 = true := by decide +kernel
theorem r962 : test S42.sheet tables 3 K42_0_231.table 230 230 962 = true := by decide +kernel
theorem r963 : test S42.sheet tables 3 K42_0_231.table 230 230 963 = true := by decide +kernel
theorem r964 : test S42.sheet tables 3 K42_0_231.table 230 230 964 = true := by decide +kernel
theorem r965 : test S42.sheet tables 3 K42_0_231.table 230 230 965 = true := by decide +kernel

theorem ok : Run S42.sheet tables 3 K42_0_231.table 230 230 960 6 :=
  (append (append (single r960) (append (single r961) (single r962))) (append (single r963) (append (single r964) (single r965))))

end
end SphericalDesigns.Construction.Triangle.R42_0_231.B16

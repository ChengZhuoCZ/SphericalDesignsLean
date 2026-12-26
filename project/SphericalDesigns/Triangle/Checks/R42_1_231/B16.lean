import SphericalDesigns.Triangle.Cover
import SphericalDesigns.Triangle.Factors.K42_1_231
import SphericalDesigns.Gram.Sets.S42
import SphericalDesigns.Moments.Tables

namespace SphericalDesigns.Construction.Triangle.R42_1_231.B16
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
theorem r960 : test S42.sheet tables 3 K42_1_231.table 230 231 960 = true := by decide +kernel
theorem r961 : test S42.sheet tables 3 K42_1_231.table 230 231 961 = true := by decide +kernel
theorem r962 : test S42.sheet tables 3 K42_1_231.table 230 231 962 = true := by decide +kernel
theorem r963 : test S42.sheet tables 3 K42_1_231.table 230 231 963 = true := by decide +kernel
theorem r964 : test S42.sheet tables 3 K42_1_231.table 230 231 964 = true := by decide +kernel

theorem ok : Run S42.sheet tables 3 K42_1_231.table 230 231 960 5 :=
  (append (append (single r960) (single r961)) (append (single r962) (append (single r963) (single r964))))

end
end SphericalDesigns.Construction.Triangle.R42_1_231.B16

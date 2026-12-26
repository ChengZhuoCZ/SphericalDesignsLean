import SphericalDesigns.Triangle.Checks.R37_1_166.B00
import SphericalDesigns.Triangle.Checks.R37_1_166.B01
import SphericalDesigns.Triangle.Checks.R37_1_166.B02
import SphericalDesigns.Triangle.Checks.R37_1_166.B03
import SphericalDesigns.Triangle.Checks.R37_1_166.B04
import SphericalDesigns.Triangle.Checks.R37_1_166.B05
import SphericalDesigns.Triangle.Checks.R37_1_166.B06
import SphericalDesigns.Triangle.Checks.R37_1_166.B07
import SphericalDesigns.Triangle.Checks.R37_1_166.B08
import SphericalDesigns.Triangle.Checks.R37_1_166.B09
import SphericalDesigns.Triangle.Checks.R37_1_166.B10
import SphericalDesigns.Triangle.Checks.R37_1_166.B11
import SphericalDesigns.Triangle.Checks.R37_1_166.B12
import SphericalDesigns.Triangle.Checks.R37_1_166.B13
import SphericalDesigns.Triangle.Checks.R37_1_166.B14

namespace SphericalDesigns.Construction.Triangle.R37_1_166
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S37.sheet tables 2 K37_1_166.table 165 159 0 856 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S37.spec K37_1_166.table 159 165 :=
  validate (m:=165) (s:=159) S37.verified bank_checked S37.fit
    pieces jet_valid K37_1_166.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R37_1_166

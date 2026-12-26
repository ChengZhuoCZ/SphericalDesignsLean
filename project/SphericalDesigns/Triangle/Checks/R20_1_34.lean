import SphericalDesigns.Triangle.Checks.R20_1_34.B00
import SphericalDesigns.Triangle.Checks.R20_1_34.B01
import SphericalDesigns.Triangle.Checks.R20_1_34.B02
import SphericalDesigns.Triangle.Checks.R20_1_34.B03
import SphericalDesigns.Triangle.Checks.R20_1_34.B04
import SphericalDesigns.Triangle.Checks.R20_1_34.B05
import SphericalDesigns.Triangle.Checks.R20_1_34.B06
import SphericalDesigns.Triangle.Checks.R20_1_34.B07
import SphericalDesigns.Triangle.Checks.R20_1_34.B08
import SphericalDesigns.Triangle.Checks.R20_1_34.B09
import SphericalDesigns.Triangle.Checks.R20_1_34.B10
import SphericalDesigns.Triangle.Checks.R20_1_34.B11
import SphericalDesigns.Triangle.Checks.R20_1_34.B12
import SphericalDesigns.Triangle.Checks.R20_1_34.B13
import SphericalDesigns.Triangle.Checks.R20_1_34.B14
import SphericalDesigns.Triangle.Checks.R20_1_34.B15

namespace SphericalDesigns.Construction.Triangle.R20_1_34
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S20.sheet tables 1 K20_1_34.table 33 33 0 919 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S20.spec K20_1_34.table 33 33 :=
  validate (m:=33) (s:=33) S20.verified bank_checked S20.fit
    pieces jet_valid K20_1_34.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R20_1_34

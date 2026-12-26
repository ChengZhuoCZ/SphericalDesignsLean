import SphericalDesigns.Triangle.Checks.R22_1_39.B00
import SphericalDesigns.Triangle.Checks.R22_1_39.B01
import SphericalDesigns.Triangle.Checks.R22_1_39.B02
import SphericalDesigns.Triangle.Checks.R22_1_39.B03
import SphericalDesigns.Triangle.Checks.R22_1_39.B04
import SphericalDesigns.Triangle.Checks.R22_1_39.B05
import SphericalDesigns.Triangle.Checks.R22_1_39.B06
import SphericalDesigns.Triangle.Checks.R22_1_39.B07
import SphericalDesigns.Triangle.Checks.R22_1_39.B08
import SphericalDesigns.Triangle.Checks.R22_1_39.B09
import SphericalDesigns.Triangle.Checks.R22_1_39.B10
import SphericalDesigns.Triangle.Checks.R22_1_39.B11
import SphericalDesigns.Triangle.Checks.R22_1_39.B12
import SphericalDesigns.Triangle.Checks.R22_1_39.B13
import SphericalDesigns.Triangle.Checks.R22_1_39.B14
import SphericalDesigns.Triangle.Checks.R22_1_39.B15

namespace SphericalDesigns.Construction.Triangle.R22_1_39
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S22.sheet tables 1 K22_1_39.table 38 39 0 916 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S22.spec K22_1_39.table 39 38 :=
  validate (m:=38) (s:=39) S22.verified bank_checked S22.fit
    pieces jet_valid K22_1_39.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R22_1_39

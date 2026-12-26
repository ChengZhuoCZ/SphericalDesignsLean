import SphericalDesigns.Triangle.Checks.R34_1_128.B00
import SphericalDesigns.Triangle.Checks.R34_1_128.B01
import SphericalDesigns.Triangle.Checks.R34_1_128.B02
import SphericalDesigns.Triangle.Checks.R34_1_128.B03
import SphericalDesigns.Triangle.Checks.R34_1_128.B04
import SphericalDesigns.Triangle.Checks.R34_1_128.B05
import SphericalDesigns.Triangle.Checks.R34_1_128.B06
import SphericalDesigns.Triangle.Checks.R34_1_128.B07
import SphericalDesigns.Triangle.Checks.R34_1_128.B08
import SphericalDesigns.Triangle.Checks.R34_1_128.B09
import SphericalDesigns.Triangle.Checks.R34_1_128.B10
import SphericalDesigns.Triangle.Checks.R34_1_128.B11
import SphericalDesigns.Triangle.Checks.R34_1_128.B12
import SphericalDesigns.Triangle.Checks.R34_1_128.B13
import SphericalDesigns.Triangle.Checks.R34_1_128.B14

namespace SphericalDesigns.Construction.Triangle.R34_1_128
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S34.sheet tables 2 K34_1_128.table 127 127 0 872 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S34.spec K34_1_128.table 127 127 :=
  validate (m:=127) (s:=127) S34.verified bank_checked S34.fit
    pieces jet_valid K34_1_128.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R34_1_128

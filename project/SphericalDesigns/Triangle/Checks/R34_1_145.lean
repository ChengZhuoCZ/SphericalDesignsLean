import SphericalDesigns.Triangle.Checks.R34_1_145.B00
import SphericalDesigns.Triangle.Checks.R34_1_145.B01
import SphericalDesigns.Triangle.Checks.R34_1_145.B02
import SphericalDesigns.Triangle.Checks.R34_1_145.B03
import SphericalDesigns.Triangle.Checks.R34_1_145.B04
import SphericalDesigns.Triangle.Checks.R34_1_145.B05
import SphericalDesigns.Triangle.Checks.R34_1_145.B06
import SphericalDesigns.Triangle.Checks.R34_1_145.B07
import SphericalDesigns.Triangle.Checks.R34_1_145.B08
import SphericalDesigns.Triangle.Checks.R34_1_145.B09
import SphericalDesigns.Triangle.Checks.R34_1_145.B10
import SphericalDesigns.Triangle.Checks.R34_1_145.B11
import SphericalDesigns.Triangle.Checks.R34_1_145.B12
import SphericalDesigns.Triangle.Checks.R34_1_145.B13
import SphericalDesigns.Triangle.Checks.R34_1_145.B14

namespace SphericalDesigns.Construction.Triangle.R34_1_145
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S34.sheet tables 2 K34_1_145.table 144 127 0 872 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S34.spec K34_1_145.table 127 144 :=
  validate (m:=144) (s:=127) S34.verified bank_checked S34.fit
    pieces jet_valid K34_1_145.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R34_1_145

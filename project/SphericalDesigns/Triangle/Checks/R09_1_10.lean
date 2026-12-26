import SphericalDesigns.Triangle.Checks.R09_1_10.B00
import SphericalDesigns.Triangle.Checks.R09_1_10.B01
import SphericalDesigns.Triangle.Checks.R09_1_10.B02
import SphericalDesigns.Triangle.Checks.R09_1_10.B03
import SphericalDesigns.Triangle.Checks.R09_1_10.B04
import SphericalDesigns.Triangle.Checks.R09_1_10.B05
import SphericalDesigns.Triangle.Checks.R09_1_10.B06
import SphericalDesigns.Triangle.Checks.R09_1_10.B07
import SphericalDesigns.Triangle.Checks.R09_1_10.B08
import SphericalDesigns.Triangle.Checks.R09_1_10.B09
import SphericalDesigns.Triangle.Checks.R09_1_10.B10
import SphericalDesigns.Triangle.Checks.R09_1_10.B11
import SphericalDesigns.Triangle.Checks.R09_1_10.B12
import SphericalDesigns.Triangle.Checks.R09_1_10.B13
import SphericalDesigns.Triangle.Checks.R09_1_10.B14
import SphericalDesigns.Triangle.Checks.R09_1_10.B15

namespace SphericalDesigns.Construction.Triangle.R09_1_10
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S09.sheet tables 0 K09_1_10.table 9 9 0 931 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S09.spec K09_1_10.table 9 9 :=
  validate (m:=9) (s:=9) S09.verified bank_checked S09.fit
    pieces jet_valid K09_1_10.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R09_1_10

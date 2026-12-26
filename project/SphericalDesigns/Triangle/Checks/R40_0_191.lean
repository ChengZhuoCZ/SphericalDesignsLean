import SphericalDesigns.Triangle.Checks.R40_0_191.B00
import SphericalDesigns.Triangle.Checks.R40_0_191.B01
import SphericalDesigns.Triangle.Checks.R40_0_191.B02
import SphericalDesigns.Triangle.Checks.R40_0_191.B03
import SphericalDesigns.Triangle.Checks.R40_0_191.B04
import SphericalDesigns.Triangle.Checks.R40_0_191.B05
import SphericalDesigns.Triangle.Checks.R40_0_191.B06
import SphericalDesigns.Triangle.Checks.R40_0_191.B07
import SphericalDesigns.Triangle.Checks.R40_0_191.B08
import SphericalDesigns.Triangle.Checks.R40_0_191.B09
import SphericalDesigns.Triangle.Checks.R40_0_191.B10
import SphericalDesigns.Triangle.Checks.R40_0_191.B11
import SphericalDesigns.Triangle.Checks.R40_0_191.B12
import SphericalDesigns.Triangle.Checks.R40_0_191.B13
import SphericalDesigns.Triangle.Checks.R40_0_191.B14
import SphericalDesigns.Triangle.Checks.R40_0_191.B15
import SphericalDesigns.Triangle.Checks.R40_0_191.B16

namespace SphericalDesigns.Construction.Triangle.R40_0_191
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S40.sheet tables 3 K40_0_191.table 190 190 0 986 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok (append B15.ok B16.ok)))))

theorem check : Verified S40.spec K40_0_191.table 190 190 :=
  validate (m:=190) (s:=190) S40.verified bank_checked S40.fit
    pieces jet_valid K40_0_191.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R40_0_191

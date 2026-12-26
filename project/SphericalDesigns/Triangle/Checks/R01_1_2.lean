import SphericalDesigns.Triangle.Checks.R01_1_2.B00
import SphericalDesigns.Triangle.Checks.R01_1_2.B01
import SphericalDesigns.Triangle.Checks.R01_1_2.B02
import SphericalDesigns.Triangle.Checks.R01_1_2.B03
import SphericalDesigns.Triangle.Checks.R01_1_2.B04
import SphericalDesigns.Triangle.Checks.R01_1_2.B05
import SphericalDesigns.Triangle.Checks.R01_1_2.B06
import SphericalDesigns.Triangle.Checks.R01_1_2.B07
import SphericalDesigns.Triangle.Checks.R01_1_2.B08
import SphericalDesigns.Triangle.Checks.R01_1_2.B09
import SphericalDesigns.Triangle.Checks.R01_1_2.B10
import SphericalDesigns.Triangle.Checks.R01_1_2.B11
import SphericalDesigns.Triangle.Checks.R01_1_2.B12
import SphericalDesigns.Triangle.Checks.R01_1_2.B13
import SphericalDesigns.Triangle.Checks.R01_1_2.B14
import SphericalDesigns.Triangle.Checks.R01_1_2.B15

namespace SphericalDesigns.Construction.Triangle.R01_1_2
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S01.sheet tables 0 K01_1_2.table 1 1 0 935 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S01.spec K01_1_2.table 1 1 :=
  validate (m:=1) (s:=1) S01.verified bank_checked S01.fit
    pieces jet_valid K01_1_2.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R01_1_2

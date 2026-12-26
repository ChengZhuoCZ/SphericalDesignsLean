import SphericalDesigns.Triangle.Checks.R03_1_4.B00
import SphericalDesigns.Triangle.Checks.R03_1_4.B01
import SphericalDesigns.Triangle.Checks.R03_1_4.B02
import SphericalDesigns.Triangle.Checks.R03_1_4.B03
import SphericalDesigns.Triangle.Checks.R03_1_4.B04
import SphericalDesigns.Triangle.Checks.R03_1_4.B05
import SphericalDesigns.Triangle.Checks.R03_1_4.B06
import SphericalDesigns.Triangle.Checks.R03_1_4.B07
import SphericalDesigns.Triangle.Checks.R03_1_4.B08
import SphericalDesigns.Triangle.Checks.R03_1_4.B09
import SphericalDesigns.Triangle.Checks.R03_1_4.B10
import SphericalDesigns.Triangle.Checks.R03_1_4.B11
import SphericalDesigns.Triangle.Checks.R03_1_4.B12
import SphericalDesigns.Triangle.Checks.R03_1_4.B13
import SphericalDesigns.Triangle.Checks.R03_1_4.B14
import SphericalDesigns.Triangle.Checks.R03_1_4.B15

namespace SphericalDesigns.Construction.Triangle.R03_1_4
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S03.sheet tables 0 K03_1_4.table 3 3 0 934 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S03.spec K03_1_4.table 3 3 :=
  validate (m:=3) (s:=3) S03.verified bank_checked S03.fit
    pieces jet_valid K03_1_4.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R03_1_4

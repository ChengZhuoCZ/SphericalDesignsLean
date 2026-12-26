import SphericalDesigns.Triangle.Checks.R35_1_153.B00
import SphericalDesigns.Triangle.Checks.R35_1_153.B01
import SphericalDesigns.Triangle.Checks.R35_1_153.B02
import SphericalDesigns.Triangle.Checks.R35_1_153.B03
import SphericalDesigns.Triangle.Checks.R35_1_153.B04
import SphericalDesigns.Triangle.Checks.R35_1_153.B05
import SphericalDesigns.Triangle.Checks.R35_1_153.B06
import SphericalDesigns.Triangle.Checks.R35_1_153.B07
import SphericalDesigns.Triangle.Checks.R35_1_153.B08
import SphericalDesigns.Triangle.Checks.R35_1_153.B09
import SphericalDesigns.Triangle.Checks.R35_1_153.B10
import SphericalDesigns.Triangle.Checks.R35_1_153.B11
import SphericalDesigns.Triangle.Checks.R35_1_153.B12
import SphericalDesigns.Triangle.Checks.R35_1_153.B13
import SphericalDesigns.Triangle.Checks.R35_1_153.B14

namespace SphericalDesigns.Construction.Triangle.R35_1_153
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S35.sheet tables 2 K35_1_153.table 152 145 0 863 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S35.spec K35_1_153.table 145 152 :=
  validate (m:=152) (s:=145) S35.verified bank_checked S35.fit
    pieces jet_valid K35_1_153.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R35_1_153

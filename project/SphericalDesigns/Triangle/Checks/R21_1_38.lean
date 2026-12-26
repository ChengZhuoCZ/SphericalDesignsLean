import SphericalDesigns.Triangle.Checks.R21_1_38.B00
import SphericalDesigns.Triangle.Checks.R21_1_38.B01
import SphericalDesigns.Triangle.Checks.R21_1_38.B02
import SphericalDesigns.Triangle.Checks.R21_1_38.B03
import SphericalDesigns.Triangle.Checks.R21_1_38.B04
import SphericalDesigns.Triangle.Checks.R21_1_38.B05
import SphericalDesigns.Triangle.Checks.R21_1_38.B06
import SphericalDesigns.Triangle.Checks.R21_1_38.B07
import SphericalDesigns.Triangle.Checks.R21_1_38.B08
import SphericalDesigns.Triangle.Checks.R21_1_38.B09
import SphericalDesigns.Triangle.Checks.R21_1_38.B10
import SphericalDesigns.Triangle.Checks.R21_1_38.B11
import SphericalDesigns.Triangle.Checks.R21_1_38.B12
import SphericalDesigns.Triangle.Checks.R21_1_38.B13
import SphericalDesigns.Triangle.Checks.R21_1_38.B14
import SphericalDesigns.Triangle.Checks.R21_1_38.B15

namespace SphericalDesigns.Construction.Triangle.R21_1_38
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S21.sheet tables 1 K21_1_38.table 37 35 0 918 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S21.spec K21_1_38.table 35 37 :=
  validate (m:=37) (s:=35) S21.verified bank_checked S21.fit
    pieces jet_valid K21_1_38.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R21_1_38

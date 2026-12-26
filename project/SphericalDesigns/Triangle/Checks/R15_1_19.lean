import SphericalDesigns.Triangle.Checks.R15_1_19.B00
import SphericalDesigns.Triangle.Checks.R15_1_19.B01
import SphericalDesigns.Triangle.Checks.R15_1_19.B02
import SphericalDesigns.Triangle.Checks.R15_1_19.B03
import SphericalDesigns.Triangle.Checks.R15_1_19.B04
import SphericalDesigns.Triangle.Checks.R15_1_19.B05
import SphericalDesigns.Triangle.Checks.R15_1_19.B06
import SphericalDesigns.Triangle.Checks.R15_1_19.B07
import SphericalDesigns.Triangle.Checks.R15_1_19.B08
import SphericalDesigns.Triangle.Checks.R15_1_19.B09
import SphericalDesigns.Triangle.Checks.R15_1_19.B10
import SphericalDesigns.Triangle.Checks.R15_1_19.B11
import SphericalDesigns.Triangle.Checks.R15_1_19.B12
import SphericalDesigns.Triangle.Checks.R15_1_19.B13
import SphericalDesigns.Triangle.Checks.R15_1_19.B14
import SphericalDesigns.Triangle.Checks.R15_1_19.B15

namespace SphericalDesigns.Construction.Triangle.R15_1_19
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S15.sheet tables 1 K15_1_19.table 18 19 0 926 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S15.spec K15_1_19.table 19 18 :=
  validate (m:=18) (s:=19) S15.verified bank_checked S15.fit
    pieces jet_valid K15_1_19.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R15_1_19

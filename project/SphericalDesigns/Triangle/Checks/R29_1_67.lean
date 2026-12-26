import SphericalDesigns.Triangle.Checks.R29_1_67.B00
import SphericalDesigns.Triangle.Checks.R29_1_67.B01
import SphericalDesigns.Triangle.Checks.R29_1_67.B02
import SphericalDesigns.Triangle.Checks.R29_1_67.B03
import SphericalDesigns.Triangle.Checks.R29_1_67.B04
import SphericalDesigns.Triangle.Checks.R29_1_67.B05
import SphericalDesigns.Triangle.Checks.R29_1_67.B06
import SphericalDesigns.Triangle.Checks.R29_1_67.B07
import SphericalDesigns.Triangle.Checks.R29_1_67.B08
import SphericalDesigns.Triangle.Checks.R29_1_67.B09
import SphericalDesigns.Triangle.Checks.R29_1_67.B10
import SphericalDesigns.Triangle.Checks.R29_1_67.B11
import SphericalDesigns.Triangle.Checks.R29_1_67.B12
import SphericalDesigns.Triangle.Checks.R29_1_67.B13
import SphericalDesigns.Triangle.Checks.R29_1_67.B14
import SphericalDesigns.Triangle.Checks.R29_1_67.B15

namespace SphericalDesigns.Construction.Triangle.R29_1_67
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S29.sheet tables 2 K29_1_67.table 66 67 0 902 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S29.spec K29_1_67.table 67 66 :=
  validate (m:=66) (s:=67) S29.verified bank_checked S29.fit
    pieces jet_valid K29_1_67.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R29_1_67

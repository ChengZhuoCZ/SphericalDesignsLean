import SphericalDesigns.Triangle.Checks.R27_1_60.B00
import SphericalDesigns.Triangle.Checks.R27_1_60.B01
import SphericalDesigns.Triangle.Checks.R27_1_60.B02
import SphericalDesigns.Triangle.Checks.R27_1_60.B03
import SphericalDesigns.Triangle.Checks.R27_1_60.B04
import SphericalDesigns.Triangle.Checks.R27_1_60.B05
import SphericalDesigns.Triangle.Checks.R27_1_60.B06
import SphericalDesigns.Triangle.Checks.R27_1_60.B07
import SphericalDesigns.Triangle.Checks.R27_1_60.B08
import SphericalDesigns.Triangle.Checks.R27_1_60.B09
import SphericalDesigns.Triangle.Checks.R27_1_60.B10
import SphericalDesigns.Triangle.Checks.R27_1_60.B11
import SphericalDesigns.Triangle.Checks.R27_1_60.B12
import SphericalDesigns.Triangle.Checks.R27_1_60.B13
import SphericalDesigns.Triangle.Checks.R27_1_60.B14
import SphericalDesigns.Triangle.Checks.R27_1_60.B15

namespace SphericalDesigns.Construction.Triangle.R27_1_60
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S27.sheet tables 1 K27_1_60.table 59 51 0 910 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S27.spec K27_1_60.table 51 59 :=
  validate (m:=59) (s:=51) S27.verified bank_checked S27.fit
    pieces jet_valid K27_1_60.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R27_1_60

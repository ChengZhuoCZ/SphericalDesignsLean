import SphericalDesigns.Triangle.Checks.R26_1_50.B00
import SphericalDesigns.Triangle.Checks.R26_1_50.B01
import SphericalDesigns.Triangle.Checks.R26_1_50.B02
import SphericalDesigns.Triangle.Checks.R26_1_50.B03
import SphericalDesigns.Triangle.Checks.R26_1_50.B04
import SphericalDesigns.Triangle.Checks.R26_1_50.B05
import SphericalDesigns.Triangle.Checks.R26_1_50.B06
import SphericalDesigns.Triangle.Checks.R26_1_50.B07
import SphericalDesigns.Triangle.Checks.R26_1_50.B08
import SphericalDesigns.Triangle.Checks.R26_1_50.B09
import SphericalDesigns.Triangle.Checks.R26_1_50.B10
import SphericalDesigns.Triangle.Checks.R26_1_50.B11
import SphericalDesigns.Triangle.Checks.R26_1_50.B12
import SphericalDesigns.Triangle.Checks.R26_1_50.B13
import SphericalDesigns.Triangle.Checks.R26_1_50.B14
import SphericalDesigns.Triangle.Checks.R26_1_50.B15

namespace SphericalDesigns.Construction.Triangle.R26_1_50
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S26.sheet tables 1 K26_1_50.table 49 49 0 911 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S26.spec K26_1_50.table 49 49 :=
  validate (m:=49) (s:=49) S26.verified bank_checked S26.fit
    pieces jet_valid K26_1_50.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R26_1_50

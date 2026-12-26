import SphericalDesigns.Triangle.Checks.R45_1_306.B00
import SphericalDesigns.Triangle.Checks.R45_1_306.B01
import SphericalDesigns.Triangle.Checks.R45_1_306.B02
import SphericalDesigns.Triangle.Checks.R45_1_306.B03
import SphericalDesigns.Triangle.Checks.R45_1_306.B04
import SphericalDesigns.Triangle.Checks.R45_1_306.B05
import SphericalDesigns.Triangle.Checks.R45_1_306.B06
import SphericalDesigns.Triangle.Checks.R45_1_306.B07
import SphericalDesigns.Triangle.Checks.R45_1_306.B08
import SphericalDesigns.Triangle.Checks.R45_1_306.B09
import SphericalDesigns.Triangle.Checks.R45_1_306.B10
import SphericalDesigns.Triangle.Checks.R45_1_306.B11
import SphericalDesigns.Triangle.Checks.R45_1_306.B12
import SphericalDesigns.Triangle.Checks.R45_1_306.B13
import SphericalDesigns.Triangle.Checks.R45_1_306.B14
import SphericalDesigns.Triangle.Checks.R45_1_306.B15

namespace SphericalDesigns.Construction.Triangle.R45_1_306
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S45.sheet tables 3 K45_1_306.table 305 301 0 930 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S45.spec K45_1_306.table 301 305 :=
  validate (m:=305) (s:=301) S45.verified bank_checked S45.fit
    pieces jet_valid K45_1_306.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R45_1_306

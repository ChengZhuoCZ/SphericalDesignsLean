import SphericalDesigns.Triangle.Checks.R24_1_42.B00
import SphericalDesigns.Triangle.Checks.R24_1_42.B01
import SphericalDesigns.Triangle.Checks.R24_1_42.B02
import SphericalDesigns.Triangle.Checks.R24_1_42.B03
import SphericalDesigns.Triangle.Checks.R24_1_42.B04
import SphericalDesigns.Triangle.Checks.R24_1_42.B05
import SphericalDesigns.Triangle.Checks.R24_1_42.B06
import SphericalDesigns.Triangle.Checks.R24_1_42.B07
import SphericalDesigns.Triangle.Checks.R24_1_42.B08
import SphericalDesigns.Triangle.Checks.R24_1_42.B09
import SphericalDesigns.Triangle.Checks.R24_1_42.B10
import SphericalDesigns.Triangle.Checks.R24_1_42.B11
import SphericalDesigns.Triangle.Checks.R24_1_42.B12
import SphericalDesigns.Triangle.Checks.R24_1_42.B13
import SphericalDesigns.Triangle.Checks.R24_1_42.B14
import SphericalDesigns.Triangle.Checks.R24_1_42.B15

namespace SphericalDesigns.Construction.Triangle.R24_1_42
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S24.sheet tables 1 K24_1_42.table 41 41 0 915 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S24.spec K24_1_42.table 41 41 :=
  validate (m:=41) (s:=41) S24.verified bank_checked S24.fit
    pieces jet_valid K24_1_42.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R24_1_42

import SphericalDesigns.Triangle.Checks.R25_1_49.B00
import SphericalDesigns.Triangle.Checks.R25_1_49.B01
import SphericalDesigns.Triangle.Checks.R25_1_49.B02
import SphericalDesigns.Triangle.Checks.R25_1_49.B03
import SphericalDesigns.Triangle.Checks.R25_1_49.B04
import SphericalDesigns.Triangle.Checks.R25_1_49.B05
import SphericalDesigns.Triangle.Checks.R25_1_49.B06
import SphericalDesigns.Triangle.Checks.R25_1_49.B07
import SphericalDesigns.Triangle.Checks.R25_1_49.B08
import SphericalDesigns.Triangle.Checks.R25_1_49.B09
import SphericalDesigns.Triangle.Checks.R25_1_49.B10
import SphericalDesigns.Triangle.Checks.R25_1_49.B11
import SphericalDesigns.Triangle.Checks.R25_1_49.B12
import SphericalDesigns.Triangle.Checks.R25_1_49.B13
import SphericalDesigns.Triangle.Checks.R25_1_49.B14
import SphericalDesigns.Triangle.Checks.R25_1_49.B15

namespace SphericalDesigns.Construction.Triangle.R25_1_49
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S25.sheet tables 1 K25_1_49.table 48 43 0 914 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S25.spec K25_1_49.table 43 48 :=
  validate (m:=48) (s:=43) S25.verified bank_checked S25.fit
    pieces jet_valid K25_1_49.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R25_1_49

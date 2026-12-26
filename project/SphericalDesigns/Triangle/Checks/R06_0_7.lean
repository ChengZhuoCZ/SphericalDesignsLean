import SphericalDesigns.Triangle.Checks.R06_0_7.B00
import SphericalDesigns.Triangle.Checks.R06_0_7.B01
import SphericalDesigns.Triangle.Checks.R06_0_7.B02
import SphericalDesigns.Triangle.Checks.R06_0_7.B03
import SphericalDesigns.Triangle.Checks.R06_0_7.B04
import SphericalDesigns.Triangle.Checks.R06_0_7.B05
import SphericalDesigns.Triangle.Checks.R06_0_7.B06
import SphericalDesigns.Triangle.Checks.R06_0_7.B07
import SphericalDesigns.Triangle.Checks.R06_0_7.B08
import SphericalDesigns.Triangle.Checks.R06_0_7.B09
import SphericalDesigns.Triangle.Checks.R06_0_7.B10
import SphericalDesigns.Triangle.Checks.R06_0_7.B11
import SphericalDesigns.Triangle.Checks.R06_0_7.B12
import SphericalDesigns.Triangle.Checks.R06_0_7.B13
import SphericalDesigns.Triangle.Checks.R06_0_7.B14
import SphericalDesigns.Triangle.Checks.R06_0_7.B15

namespace SphericalDesigns.Construction.Triangle.R06_0_7
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S06.sheet tables 0 K06_0_7.table 6 6 0 933 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S06.spec K06_0_7.table 6 6 :=
  validate (m:=6) (s:=6) S06.verified bank_checked S06.fit
    pieces jet_valid K06_0_7.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R06_0_7

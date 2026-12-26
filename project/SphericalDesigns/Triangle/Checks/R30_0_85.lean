import SphericalDesigns.Triangle.Checks.R30_0_85.B00
import SphericalDesigns.Triangle.Checks.R30_0_85.B01
import SphericalDesigns.Triangle.Checks.R30_0_85.B02
import SphericalDesigns.Triangle.Checks.R30_0_85.B03
import SphericalDesigns.Triangle.Checks.R30_0_85.B04
import SphericalDesigns.Triangle.Checks.R30_0_85.B05
import SphericalDesigns.Triangle.Checks.R30_0_85.B06
import SphericalDesigns.Triangle.Checks.R30_0_85.B07
import SphericalDesigns.Triangle.Checks.R30_0_85.B08
import SphericalDesigns.Triangle.Checks.R30_0_85.B09
import SphericalDesigns.Triangle.Checks.R30_0_85.B10
import SphericalDesigns.Triangle.Checks.R30_0_85.B11
import SphericalDesigns.Triangle.Checks.R30_0_85.B12
import SphericalDesigns.Triangle.Checks.R30_0_85.B13
import SphericalDesigns.Triangle.Checks.R30_0_85.B14

namespace SphericalDesigns.Construction.Triangle.R30_0_85
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S30.sheet tables 2 K30_0_85.table 84 78 0 897 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S30.spec K30_0_85.table 78 84 :=
  validate (m:=84) (s:=78) S30.verified bank_checked S30.fit
    pieces jet_valid K30_0_85.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R30_0_85

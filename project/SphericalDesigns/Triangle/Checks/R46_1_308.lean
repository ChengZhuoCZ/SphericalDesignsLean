import SphericalDesigns.Triangle.Checks.R46_1_308.B00
import SphericalDesigns.Triangle.Checks.R46_1_308.B01
import SphericalDesigns.Triangle.Checks.R46_1_308.B02
import SphericalDesigns.Triangle.Checks.R46_1_308.B03
import SphericalDesigns.Triangle.Checks.R46_1_308.B04
import SphericalDesigns.Triangle.Checks.R46_1_308.B05
import SphericalDesigns.Triangle.Checks.R46_1_308.B06
import SphericalDesigns.Triangle.Checks.R46_1_308.B07
import SphericalDesigns.Triangle.Checks.R46_1_308.B08
import SphericalDesigns.Triangle.Checks.R46_1_308.B09
import SphericalDesigns.Triangle.Checks.R46_1_308.B10
import SphericalDesigns.Triangle.Checks.R46_1_308.B11
import SphericalDesigns.Triangle.Checks.R46_1_308.B12
import SphericalDesigns.Triangle.Checks.R46_1_308.B13
import SphericalDesigns.Triangle.Checks.R46_1_308.B14
import SphericalDesigns.Triangle.Checks.R46_1_308.B15

namespace SphericalDesigns.Construction.Triangle.R46_1_308
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S46.sheet tables 3 K46_1_308.table 307 307 0 927 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S46.spec K46_1_308.table 307 307 :=
  validate (m:=307) (s:=307) S46.verified bank_checked S46.fit
    pieces jet_valid K46_1_308.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R46_1_308

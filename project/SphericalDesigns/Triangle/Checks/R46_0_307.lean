import SphericalDesigns.Triangle.Checks.R46_0_307.B00
import SphericalDesigns.Triangle.Checks.R46_0_307.B01
import SphericalDesigns.Triangle.Checks.R46_0_307.B02
import SphericalDesigns.Triangle.Checks.R46_0_307.B03
import SphericalDesigns.Triangle.Checks.R46_0_307.B04
import SphericalDesigns.Triangle.Checks.R46_0_307.B05
import SphericalDesigns.Triangle.Checks.R46_0_307.B06
import SphericalDesigns.Triangle.Checks.R46_0_307.B07
import SphericalDesigns.Triangle.Checks.R46_0_307.B08
import SphericalDesigns.Triangle.Checks.R46_0_307.B09
import SphericalDesigns.Triangle.Checks.R46_0_307.B10
import SphericalDesigns.Triangle.Checks.R46_0_307.B11
import SphericalDesigns.Triangle.Checks.R46_0_307.B12
import SphericalDesigns.Triangle.Checks.R46_0_307.B13
import SphericalDesigns.Triangle.Checks.R46_0_307.B14
import SphericalDesigns.Triangle.Checks.R46_0_307.B15

namespace SphericalDesigns.Construction.Triangle.R46_0_307
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S46.sheet tables 3 K46_0_307.table 306 306 0 928 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S46.spec K46_0_307.table 306 306 :=
  validate (m:=306) (s:=306) S46.verified bank_checked S46.fit
    pieces jet_valid K46_0_307.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R46_0_307

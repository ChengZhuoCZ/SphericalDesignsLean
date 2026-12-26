import SphericalDesigns.Triangle.Checks.R08_0_9.B00
import SphericalDesigns.Triangle.Checks.R08_0_9.B01
import SphericalDesigns.Triangle.Checks.R08_0_9.B02
import SphericalDesigns.Triangle.Checks.R08_0_9.B03
import SphericalDesigns.Triangle.Checks.R08_0_9.B04
import SphericalDesigns.Triangle.Checks.R08_0_9.B05
import SphericalDesigns.Triangle.Checks.R08_0_9.B06
import SphericalDesigns.Triangle.Checks.R08_0_9.B07
import SphericalDesigns.Triangle.Checks.R08_0_9.B08
import SphericalDesigns.Triangle.Checks.R08_0_9.B09
import SphericalDesigns.Triangle.Checks.R08_0_9.B10
import SphericalDesigns.Triangle.Checks.R08_0_9.B11
import SphericalDesigns.Triangle.Checks.R08_0_9.B12
import SphericalDesigns.Triangle.Checks.R08_0_9.B13
import SphericalDesigns.Triangle.Checks.R08_0_9.B14
import SphericalDesigns.Triangle.Checks.R08_0_9.B15

namespace SphericalDesigns.Construction.Triangle.R08_0_9
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S08.sheet tables 0 K08_0_9.table 8 8 0 932 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S08.spec K08_0_9.table 8 8 :=
  validate (m:=8) (s:=8) S08.verified bank_checked S08.fit
    pieces jet_valid K08_0_9.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R08_0_9

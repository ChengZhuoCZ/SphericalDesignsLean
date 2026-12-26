import SphericalDesigns.Triangle.Checks.R02_0_3.B00
import SphericalDesigns.Triangle.Checks.R02_0_3.B01
import SphericalDesigns.Triangle.Checks.R02_0_3.B02
import SphericalDesigns.Triangle.Checks.R02_0_3.B03
import SphericalDesigns.Triangle.Checks.R02_0_3.B04
import SphericalDesigns.Triangle.Checks.R02_0_3.B05
import SphericalDesigns.Triangle.Checks.R02_0_3.B06
import SphericalDesigns.Triangle.Checks.R02_0_3.B07
import SphericalDesigns.Triangle.Checks.R02_0_3.B08
import SphericalDesigns.Triangle.Checks.R02_0_3.B09
import SphericalDesigns.Triangle.Checks.R02_0_3.B10
import SphericalDesigns.Triangle.Checks.R02_0_3.B11
import SphericalDesigns.Triangle.Checks.R02_0_3.B12
import SphericalDesigns.Triangle.Checks.R02_0_3.B13
import SphericalDesigns.Triangle.Checks.R02_0_3.B14
import SphericalDesigns.Triangle.Checks.R02_0_3.B15

namespace SphericalDesigns.Construction.Triangle.R02_0_3
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S02.sheet tables 0 K02_0_3.table 2 2 0 935 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S02.spec K02_0_3.table 2 2 :=
  validate (m:=2) (s:=2) S02.verified bank_checked S02.fit
    pieces jet_valid K02_0_3.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R02_0_3

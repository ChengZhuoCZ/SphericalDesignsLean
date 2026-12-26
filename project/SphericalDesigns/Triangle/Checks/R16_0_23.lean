import SphericalDesigns.Triangle.Checks.R16_0_23.B00
import SphericalDesigns.Triangle.Checks.R16_0_23.B01
import SphericalDesigns.Triangle.Checks.R16_0_23.B02
import SphericalDesigns.Triangle.Checks.R16_0_23.B03
import SphericalDesigns.Triangle.Checks.R16_0_23.B04
import SphericalDesigns.Triangle.Checks.R16_0_23.B05
import SphericalDesigns.Triangle.Checks.R16_0_23.B06
import SphericalDesigns.Triangle.Checks.R16_0_23.B07
import SphericalDesigns.Triangle.Checks.R16_0_23.B08
import SphericalDesigns.Triangle.Checks.R16_0_23.B09
import SphericalDesigns.Triangle.Checks.R16_0_23.B10
import SphericalDesigns.Triangle.Checks.R16_0_23.B11
import SphericalDesigns.Triangle.Checks.R16_0_23.B12
import SphericalDesigns.Triangle.Checks.R16_0_23.B13
import SphericalDesigns.Triangle.Checks.R16_0_23.B14
import SphericalDesigns.Triangle.Checks.R16_0_23.B15

namespace SphericalDesigns.Construction.Triangle.R16_0_23
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S16.sheet tables 1 K16_0_23.table 22 22 0 925 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S16.spec K16_0_23.table 22 22 :=
  validate (m:=22) (s:=22) S16.verified bank_checked S16.fit
    pieces jet_valid K16_0_23.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R16_0_23

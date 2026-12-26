import SphericalDesigns.Triangle.Checks.R27_0_51.B00
import SphericalDesigns.Triangle.Checks.R27_0_51.B01
import SphericalDesigns.Triangle.Checks.R27_0_51.B02
import SphericalDesigns.Triangle.Checks.R27_0_51.B03
import SphericalDesigns.Triangle.Checks.R27_0_51.B04
import SphericalDesigns.Triangle.Checks.R27_0_51.B05
import SphericalDesigns.Triangle.Checks.R27_0_51.B06
import SphericalDesigns.Triangle.Checks.R27_0_51.B07
import SphericalDesigns.Triangle.Checks.R27_0_51.B08
import SphericalDesigns.Triangle.Checks.R27_0_51.B09
import SphericalDesigns.Triangle.Checks.R27_0_51.B10
import SphericalDesigns.Triangle.Checks.R27_0_51.B11
import SphericalDesigns.Triangle.Checks.R27_0_51.B12
import SphericalDesigns.Triangle.Checks.R27_0_51.B13
import SphericalDesigns.Triangle.Checks.R27_0_51.B14
import SphericalDesigns.Triangle.Checks.R27_0_51.B15

namespace SphericalDesigns.Construction.Triangle.R27_0_51
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S27.sheet tables 1 K27_0_51.table 50 50 0 911 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S27.spec K27_0_51.table 50 50 :=
  validate (m:=50) (s:=50) S27.verified bank_checked S27.fit
    pieces jet_valid K27_0_51.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R27_0_51

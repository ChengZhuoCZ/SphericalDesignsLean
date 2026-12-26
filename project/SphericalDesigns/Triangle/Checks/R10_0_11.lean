import SphericalDesigns.Triangle.Checks.R10_0_11.B00
import SphericalDesigns.Triangle.Checks.R10_0_11.B01
import SphericalDesigns.Triangle.Checks.R10_0_11.B02
import SphericalDesigns.Triangle.Checks.R10_0_11.B03
import SphericalDesigns.Triangle.Checks.R10_0_11.B04
import SphericalDesigns.Triangle.Checks.R10_0_11.B05
import SphericalDesigns.Triangle.Checks.R10_0_11.B06
import SphericalDesigns.Triangle.Checks.R10_0_11.B07
import SphericalDesigns.Triangle.Checks.R10_0_11.B08
import SphericalDesigns.Triangle.Checks.R10_0_11.B09
import SphericalDesigns.Triangle.Checks.R10_0_11.B10
import SphericalDesigns.Triangle.Checks.R10_0_11.B11
import SphericalDesigns.Triangle.Checks.R10_0_11.B12
import SphericalDesigns.Triangle.Checks.R10_0_11.B13
import SphericalDesigns.Triangle.Checks.R10_0_11.B14
import SphericalDesigns.Triangle.Checks.R10_0_11.B15

namespace SphericalDesigns.Construction.Triangle.R10_0_11
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S10.sheet tables 1 K10_0_11.table 10 10 0 931 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S10.spec K10_0_11.table 10 10 :=
  validate (m:=10) (s:=10) S10.verified bank_checked S10.fit
    pieces jet_valid K10_0_11.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R10_0_11

import SphericalDesigns.Triangle.Checks.R14_0_16.B00
import SphericalDesigns.Triangle.Checks.R14_0_16.B01
import SphericalDesigns.Triangle.Checks.R14_0_16.B02
import SphericalDesigns.Triangle.Checks.R14_0_16.B03
import SphericalDesigns.Triangle.Checks.R14_0_16.B04
import SphericalDesigns.Triangle.Checks.R14_0_16.B05
import SphericalDesigns.Triangle.Checks.R14_0_16.B06
import SphericalDesigns.Triangle.Checks.R14_0_16.B07
import SphericalDesigns.Triangle.Checks.R14_0_16.B08
import SphericalDesigns.Triangle.Checks.R14_0_16.B09
import SphericalDesigns.Triangle.Checks.R14_0_16.B10
import SphericalDesigns.Triangle.Checks.R14_0_16.B11
import SphericalDesigns.Triangle.Checks.R14_0_16.B12
import SphericalDesigns.Triangle.Checks.R14_0_16.B13
import SphericalDesigns.Triangle.Checks.R14_0_16.B14
import SphericalDesigns.Triangle.Checks.R14_0_16.B15

namespace SphericalDesigns.Construction.Triangle.R14_0_16
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S14.sheet tables 1 K14_0_16.table 15 16 0 928 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S14.spec K14_0_16.table 16 15 :=
  validate (m:=15) (s:=16) S14.verified bank_checked S14.fit
    pieces jet_valid K14_0_16.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R14_0_16

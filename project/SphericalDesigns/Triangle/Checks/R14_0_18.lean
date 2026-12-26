import SphericalDesigns.Triangle.Checks.R14_0_18.B00
import SphericalDesigns.Triangle.Checks.R14_0_18.B01
import SphericalDesigns.Triangle.Checks.R14_0_18.B02
import SphericalDesigns.Triangle.Checks.R14_0_18.B03
import SphericalDesigns.Triangle.Checks.R14_0_18.B04
import SphericalDesigns.Triangle.Checks.R14_0_18.B05
import SphericalDesigns.Triangle.Checks.R14_0_18.B06
import SphericalDesigns.Triangle.Checks.R14_0_18.B07
import SphericalDesigns.Triangle.Checks.R14_0_18.B08
import SphericalDesigns.Triangle.Checks.R14_0_18.B09
import SphericalDesigns.Triangle.Checks.R14_0_18.B10
import SphericalDesigns.Triangle.Checks.R14_0_18.B11
import SphericalDesigns.Triangle.Checks.R14_0_18.B12
import SphericalDesigns.Triangle.Checks.R14_0_18.B13
import SphericalDesigns.Triangle.Checks.R14_0_18.B14
import SphericalDesigns.Triangle.Checks.R14_0_18.B15

namespace SphericalDesigns.Construction.Triangle.R14_0_18
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S14.sheet tables 1 K14_0_18.table 17 16 0 928 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S14.spec K14_0_18.table 16 17 :=
  validate (m:=17) (s:=16) S14.verified bank_checked S14.fit
    pieces jet_valid K14_0_18.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R14_0_18

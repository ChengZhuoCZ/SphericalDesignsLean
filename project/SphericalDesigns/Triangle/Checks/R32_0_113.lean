import SphericalDesigns.Triangle.Checks.R32_0_113.B00
import SphericalDesigns.Triangle.Checks.R32_0_113.B01
import SphericalDesigns.Triangle.Checks.R32_0_113.B02
import SphericalDesigns.Triangle.Checks.R32_0_113.B03
import SphericalDesigns.Triangle.Checks.R32_0_113.B04
import SphericalDesigns.Triangle.Checks.R32_0_113.B05
import SphericalDesigns.Triangle.Checks.R32_0_113.B06
import SphericalDesigns.Triangle.Checks.R32_0_113.B07
import SphericalDesigns.Triangle.Checks.R32_0_113.B08
import SphericalDesigns.Triangle.Checks.R32_0_113.B09
import SphericalDesigns.Triangle.Checks.R32_0_113.B10
import SphericalDesigns.Triangle.Checks.R32_0_113.B11
import SphericalDesigns.Triangle.Checks.R32_0_113.B12
import SphericalDesigns.Triangle.Checks.R32_0_113.B13
import SphericalDesigns.Triangle.Checks.R32_0_113.B14

namespace SphericalDesigns.Construction.Triangle.R32_0_113
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S32.sheet tables 2 K32_0_113.table 112 100 0 886 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S32.spec K32_0_113.table 100 112 :=
  validate (m:=112) (s:=100) S32.verified bank_checked S32.fit
    pieces jet_valid K32_0_113.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R32_0_113

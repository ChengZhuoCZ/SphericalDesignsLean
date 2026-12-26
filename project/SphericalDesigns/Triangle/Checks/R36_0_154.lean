import SphericalDesigns.Triangle.Checks.R36_0_154.B00
import SphericalDesigns.Triangle.Checks.R36_0_154.B01
import SphericalDesigns.Triangle.Checks.R36_0_154.B02
import SphericalDesigns.Triangle.Checks.R36_0_154.B03
import SphericalDesigns.Triangle.Checks.R36_0_154.B04
import SphericalDesigns.Triangle.Checks.R36_0_154.B05
import SphericalDesigns.Triangle.Checks.R36_0_154.B06
import SphericalDesigns.Triangle.Checks.R36_0_154.B07
import SphericalDesigns.Triangle.Checks.R36_0_154.B08
import SphericalDesigns.Triangle.Checks.R36_0_154.B09
import SphericalDesigns.Triangle.Checks.R36_0_154.B10
import SphericalDesigns.Triangle.Checks.R36_0_154.B11
import SphericalDesigns.Triangle.Checks.R36_0_154.B12
import SphericalDesigns.Triangle.Checks.R36_0_154.B13
import SphericalDesigns.Triangle.Checks.R36_0_154.B14

namespace SphericalDesigns.Construction.Triangle.R36_0_154
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S36.sheet tables 2 K36_0_154.table 153 154 0 859 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S36.spec K36_0_154.table 154 153 :=
  validate (m:=153) (s:=154) S36.verified bank_checked S36.fit
    pieces jet_valid K36_0_154.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R36_0_154

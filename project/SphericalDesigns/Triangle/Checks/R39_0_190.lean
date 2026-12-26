import SphericalDesigns.Triangle.Checks.R39_0_190.B00
import SphericalDesigns.Triangle.Checks.R39_0_190.B01
import SphericalDesigns.Triangle.Checks.R39_0_190.B02
import SphericalDesigns.Triangle.Checks.R39_0_190.B03
import SphericalDesigns.Triangle.Checks.R39_0_190.B04
import SphericalDesigns.Triangle.Checks.R39_0_190.B05
import SphericalDesigns.Triangle.Checks.R39_0_190.B06
import SphericalDesigns.Triangle.Checks.R39_0_190.B07
import SphericalDesigns.Triangle.Checks.R39_0_190.B08
import SphericalDesigns.Triangle.Checks.R39_0_190.B09
import SphericalDesigns.Triangle.Checks.R39_0_190.B10
import SphericalDesigns.Triangle.Checks.R39_0_190.B11
import SphericalDesigns.Triangle.Checks.R39_0_190.B12
import SphericalDesigns.Triangle.Checks.R39_0_190.B13
import SphericalDesigns.Triangle.Checks.R39_0_190.B14

namespace SphericalDesigns.Construction.Triangle.R39_0_190
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S39.sheet tables 2 K39_0_190.table 189 188 0 842 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S39.spec K39_0_190.table 188 189 :=
  validate (m:=189) (s:=188) S39.verified bank_checked S39.fit
    pieces jet_valid K39_0_190.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R39_0_190

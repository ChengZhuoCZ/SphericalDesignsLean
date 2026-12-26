import SphericalDesigns.Triangle.Checks.R39_0_188.B00
import SphericalDesigns.Triangle.Checks.R39_0_188.B01
import SphericalDesigns.Triangle.Checks.R39_0_188.B02
import SphericalDesigns.Triangle.Checks.R39_0_188.B03
import SphericalDesigns.Triangle.Checks.R39_0_188.B04
import SphericalDesigns.Triangle.Checks.R39_0_188.B05
import SphericalDesigns.Triangle.Checks.R39_0_188.B06
import SphericalDesigns.Triangle.Checks.R39_0_188.B07
import SphericalDesigns.Triangle.Checks.R39_0_188.B08
import SphericalDesigns.Triangle.Checks.R39_0_188.B09
import SphericalDesigns.Triangle.Checks.R39_0_188.B10
import SphericalDesigns.Triangle.Checks.R39_0_188.B11
import SphericalDesigns.Triangle.Checks.R39_0_188.B12
import SphericalDesigns.Triangle.Checks.R39_0_188.B13
import SphericalDesigns.Triangle.Checks.R39_0_188.B14

namespace SphericalDesigns.Construction.Triangle.R39_0_188
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S39.sheet tables 2 K39_0_188.table 187 188 0 842 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S39.spec K39_0_188.table 188 187 :=
  validate (m:=187) (s:=188) S39.verified bank_checked S39.fit
    pieces jet_valid K39_0_188.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R39_0_188

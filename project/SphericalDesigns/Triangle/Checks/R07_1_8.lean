import SphericalDesigns.Triangle.Checks.R07_1_8.B00
import SphericalDesigns.Triangle.Checks.R07_1_8.B01
import SphericalDesigns.Triangle.Checks.R07_1_8.B02
import SphericalDesigns.Triangle.Checks.R07_1_8.B03
import SphericalDesigns.Triangle.Checks.R07_1_8.B04
import SphericalDesigns.Triangle.Checks.R07_1_8.B05
import SphericalDesigns.Triangle.Checks.R07_1_8.B06
import SphericalDesigns.Triangle.Checks.R07_1_8.B07
import SphericalDesigns.Triangle.Checks.R07_1_8.B08
import SphericalDesigns.Triangle.Checks.R07_1_8.B09
import SphericalDesigns.Triangle.Checks.R07_1_8.B10
import SphericalDesigns.Triangle.Checks.R07_1_8.B11
import SphericalDesigns.Triangle.Checks.R07_1_8.B12
import SphericalDesigns.Triangle.Checks.R07_1_8.B13
import SphericalDesigns.Triangle.Checks.R07_1_8.B14
import SphericalDesigns.Triangle.Checks.R07_1_8.B15

namespace SphericalDesigns.Construction.Triangle.R07_1_8
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S07.sheet tables 0 K07_1_8.table 7 7 0 932 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S07.spec K07_1_8.table 7 7 :=
  validate (m:=7) (s:=7) S07.verified bank_checked S07.fit
    pieces jet_valid K07_1_8.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R07_1_8

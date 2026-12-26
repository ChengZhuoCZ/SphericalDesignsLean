import SphericalDesigns.Triangle.Checks.R41_1_207.B00
import SphericalDesigns.Triangle.Checks.R41_1_207.B01
import SphericalDesigns.Triangle.Checks.R41_1_207.B02
import SphericalDesigns.Triangle.Checks.R41_1_207.B03
import SphericalDesigns.Triangle.Checks.R41_1_207.B04
import SphericalDesigns.Triangle.Checks.R41_1_207.B05
import SphericalDesigns.Triangle.Checks.R41_1_207.B06
import SphericalDesigns.Triangle.Checks.R41_1_207.B07
import SphericalDesigns.Triangle.Checks.R41_1_207.B08
import SphericalDesigns.Triangle.Checks.R41_1_207.B09
import SphericalDesigns.Triangle.Checks.R41_1_207.B10
import SphericalDesigns.Triangle.Checks.R41_1_207.B11
import SphericalDesigns.Triangle.Checks.R41_1_207.B12
import SphericalDesigns.Triangle.Checks.R41_1_207.B13
import SphericalDesigns.Triangle.Checks.R41_1_207.B14
import SphericalDesigns.Triangle.Checks.R41_1_207.B15
import SphericalDesigns.Triangle.Checks.R41_1_207.B16

namespace SphericalDesigns.Construction.Triangle.R41_1_207
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S41.sheet tables 3 K41_1_207.table 206 207 0 977 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok (append B15.ok B16.ok)))))

theorem check : Verified S41.spec K41_1_207.table 207 206 :=
  validate (m:=206) (s:=207) S41.verified bank_checked S41.fit
    pieces jet_valid K41_1_207.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R41_1_207

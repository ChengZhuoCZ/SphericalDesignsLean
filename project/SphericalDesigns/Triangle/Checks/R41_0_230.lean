import SphericalDesigns.Triangle.Checks.R41_0_230.B00
import SphericalDesigns.Triangle.Checks.R41_0_230.B01
import SphericalDesigns.Triangle.Checks.R41_0_230.B02
import SphericalDesigns.Triangle.Checks.R41_0_230.B03
import SphericalDesigns.Triangle.Checks.R41_0_230.B04
import SphericalDesigns.Triangle.Checks.R41_0_230.B05
import SphericalDesigns.Triangle.Checks.R41_0_230.B06
import SphericalDesigns.Triangle.Checks.R41_0_230.B07
import SphericalDesigns.Triangle.Checks.R41_0_230.B08
import SphericalDesigns.Triangle.Checks.R41_0_230.B09
import SphericalDesigns.Triangle.Checks.R41_0_230.B10
import SphericalDesigns.Triangle.Checks.R41_0_230.B11
import SphericalDesigns.Triangle.Checks.R41_0_230.B12
import SphericalDesigns.Triangle.Checks.R41_0_230.B13
import SphericalDesigns.Triangle.Checks.R41_0_230.B14
import SphericalDesigns.Triangle.Checks.R41_0_230.B15
import SphericalDesigns.Triangle.Checks.R41_0_230.B16

namespace SphericalDesigns.Construction.Triangle.R41_0_230
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S41.sheet tables 3 K41_0_230.table 229 206 0 978 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok (append B15.ok B16.ok)))))

theorem check : Verified S41.spec K41_0_230.table 206 229 :=
  validate (m:=229) (s:=206) S41.verified bank_checked S41.fit
    pieces jet_valid K41_0_230.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R41_0_230

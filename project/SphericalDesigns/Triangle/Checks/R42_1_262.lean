import SphericalDesigns.Triangle.Checks.R42_1_262.B00
import SphericalDesigns.Triangle.Checks.R42_1_262.B01
import SphericalDesigns.Triangle.Checks.R42_1_262.B02
import SphericalDesigns.Triangle.Checks.R42_1_262.B03
import SphericalDesigns.Triangle.Checks.R42_1_262.B04
import SphericalDesigns.Triangle.Checks.R42_1_262.B05
import SphericalDesigns.Triangle.Checks.R42_1_262.B06
import SphericalDesigns.Triangle.Checks.R42_1_262.B07
import SphericalDesigns.Triangle.Checks.R42_1_262.B08
import SphericalDesigns.Triangle.Checks.R42_1_262.B09
import SphericalDesigns.Triangle.Checks.R42_1_262.B10
import SphericalDesigns.Triangle.Checks.R42_1_262.B11
import SphericalDesigns.Triangle.Checks.R42_1_262.B12
import SphericalDesigns.Triangle.Checks.R42_1_262.B13
import SphericalDesigns.Triangle.Checks.R42_1_262.B14
import SphericalDesigns.Triangle.Checks.R42_1_262.B15
import SphericalDesigns.Triangle.Checks.R42_1_262.B16

namespace SphericalDesigns.Construction.Triangle.R42_1_262
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S42.sheet tables 3 K42_1_262.table 261 231 0 965 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok (append B15.ok B16.ok)))))

theorem check : Verified S42.spec K42_1_262.table 231 261 :=
  validate (m:=261) (s:=231) S42.verified bank_checked S42.fit
    pieces jet_valid K42_1_262.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R42_1_262

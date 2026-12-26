import SphericalDesigns.Triangle.Checks.R43_1_263.B00
import SphericalDesigns.Triangle.Checks.R43_1_263.B01
import SphericalDesigns.Triangle.Checks.R43_1_263.B02
import SphericalDesigns.Triangle.Checks.R43_1_263.B03
import SphericalDesigns.Triangle.Checks.R43_1_263.B04
import SphericalDesigns.Triangle.Checks.R43_1_263.B05
import SphericalDesigns.Triangle.Checks.R43_1_263.B06
import SphericalDesigns.Triangle.Checks.R43_1_263.B07
import SphericalDesigns.Triangle.Checks.R43_1_263.B08
import SphericalDesigns.Triangle.Checks.R43_1_263.B09
import SphericalDesigns.Triangle.Checks.R43_1_263.B10
import SphericalDesigns.Triangle.Checks.R43_1_263.B11
import SphericalDesigns.Triangle.Checks.R43_1_263.B12
import SphericalDesigns.Triangle.Checks.R43_1_263.B13
import SphericalDesigns.Triangle.Checks.R43_1_263.B14
import SphericalDesigns.Triangle.Checks.R43_1_263.B15

namespace SphericalDesigns.Construction.Triangle.R43_1_263
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S43.sheet tables 3 K43_1_263.table 262 263 0 949 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S43.spec K43_1_263.table 263 262 :=
  validate (m:=262) (s:=263) S43.verified bank_checked S43.fit
    pieces jet_valid K43_1_263.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R43_1_263

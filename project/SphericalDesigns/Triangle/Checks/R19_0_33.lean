import SphericalDesigns.Triangle.Checks.R19_0_33.B00
import SphericalDesigns.Triangle.Checks.R19_0_33.B01
import SphericalDesigns.Triangle.Checks.R19_0_33.B02
import SphericalDesigns.Triangle.Checks.R19_0_33.B03
import SphericalDesigns.Triangle.Checks.R19_0_33.B04
import SphericalDesigns.Triangle.Checks.R19_0_33.B05
import SphericalDesigns.Triangle.Checks.R19_0_33.B06
import SphericalDesigns.Triangle.Checks.R19_0_33.B07
import SphericalDesigns.Triangle.Checks.R19_0_33.B08
import SphericalDesigns.Triangle.Checks.R19_0_33.B09
import SphericalDesigns.Triangle.Checks.R19_0_33.B10
import SphericalDesigns.Triangle.Checks.R19_0_33.B11
import SphericalDesigns.Triangle.Checks.R19_0_33.B12
import SphericalDesigns.Triangle.Checks.R19_0_33.B13
import SphericalDesigns.Triangle.Checks.R19_0_33.B14
import SphericalDesigns.Triangle.Checks.R19_0_33.B15

namespace SphericalDesigns.Construction.Triangle.R19_0_33
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S19.sheet tables 1 K19_0_33.table 32 32 0 920 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S19.spec K19_0_33.table 32 32 :=
  validate (m:=32) (s:=32) S19.verified bank_checked S19.fit
    pieces jet_valid K19_0_33.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R19_0_33

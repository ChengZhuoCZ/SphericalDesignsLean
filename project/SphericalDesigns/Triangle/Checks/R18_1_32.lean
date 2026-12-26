import SphericalDesigns.Triangle.Checks.R18_1_32.B00
import SphericalDesigns.Triangle.Checks.R18_1_32.B01
import SphericalDesigns.Triangle.Checks.R18_1_32.B02
import SphericalDesigns.Triangle.Checks.R18_1_32.B03
import SphericalDesigns.Triangle.Checks.R18_1_32.B04
import SphericalDesigns.Triangle.Checks.R18_1_32.B05
import SphericalDesigns.Triangle.Checks.R18_1_32.B06
import SphericalDesigns.Triangle.Checks.R18_1_32.B07
import SphericalDesigns.Triangle.Checks.R18_1_32.B08
import SphericalDesigns.Triangle.Checks.R18_1_32.B09
import SphericalDesigns.Triangle.Checks.R18_1_32.B10
import SphericalDesigns.Triangle.Checks.R18_1_32.B11
import SphericalDesigns.Triangle.Checks.R18_1_32.B12
import SphericalDesigns.Triangle.Checks.R18_1_32.B13
import SphericalDesigns.Triangle.Checks.R18_1_32.B14
import SphericalDesigns.Triangle.Checks.R18_1_32.B15

namespace SphericalDesigns.Construction.Triangle.R18_1_32
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S18.sheet tables 1 K18_1_32.table 31 25 0 923 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S18.spec K18_1_32.table 25 31 :=
  validate (m:=31) (s:=25) S18.verified bank_checked S18.fit
    pieces jet_valid K18_1_32.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R18_1_32

import SphericalDesigns.Triangle.Checks.R12_1_14.B00
import SphericalDesigns.Triangle.Checks.R12_1_14.B01
import SphericalDesigns.Triangle.Checks.R12_1_14.B02
import SphericalDesigns.Triangle.Checks.R12_1_14.B03
import SphericalDesigns.Triangle.Checks.R12_1_14.B04
import SphericalDesigns.Triangle.Checks.R12_1_14.B05
import SphericalDesigns.Triangle.Checks.R12_1_14.B06
import SphericalDesigns.Triangle.Checks.R12_1_14.B07
import SphericalDesigns.Triangle.Checks.R12_1_14.B08
import SphericalDesigns.Triangle.Checks.R12_1_14.B09
import SphericalDesigns.Triangle.Checks.R12_1_14.B10
import SphericalDesigns.Triangle.Checks.R12_1_14.B11
import SphericalDesigns.Triangle.Checks.R12_1_14.B12
import SphericalDesigns.Triangle.Checks.R12_1_14.B13
import SphericalDesigns.Triangle.Checks.R12_1_14.B14
import SphericalDesigns.Triangle.Checks.R12_1_14.B15

namespace SphericalDesigns.Construction.Triangle.R12_1_14
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S12.sheet tables 1 K12_1_14.table 13 13 0 929 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S12.spec K12_1_14.table 13 13 :=
  validate (m:=13) (s:=13) S12.verified bank_checked S12.fit
    pieces jet_valid K12_1_14.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R12_1_14

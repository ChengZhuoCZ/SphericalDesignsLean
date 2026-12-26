import SphericalDesigns.Triangle.Checks.R28_0_61.B00
import SphericalDesigns.Triangle.Checks.R28_0_61.B01
import SphericalDesigns.Triangle.Checks.R28_0_61.B02
import SphericalDesigns.Triangle.Checks.R28_0_61.B03
import SphericalDesigns.Triangle.Checks.R28_0_61.B04
import SphericalDesigns.Triangle.Checks.R28_0_61.B05
import SphericalDesigns.Triangle.Checks.R28_0_61.B06
import SphericalDesigns.Triangle.Checks.R28_0_61.B07
import SphericalDesigns.Triangle.Checks.R28_0_61.B08
import SphericalDesigns.Triangle.Checks.R28_0_61.B09
import SphericalDesigns.Triangle.Checks.R28_0_61.B10
import SphericalDesigns.Triangle.Checks.R28_0_61.B11
import SphericalDesigns.Triangle.Checks.R28_0_61.B12
import SphericalDesigns.Triangle.Checks.R28_0_61.B13
import SphericalDesigns.Triangle.Checks.R28_0_61.B14
import SphericalDesigns.Triangle.Checks.R28_0_61.B15

namespace SphericalDesigns.Construction.Triangle.R28_0_61
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S28.sheet tables 1 K28_0_61.table 60 60 0 906 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S28.spec K28_0_61.table 60 60 :=
  validate (m:=60) (s:=60) S28.verified bank_checked S28.fit
    pieces jet_valid K28_0_61.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R28_0_61

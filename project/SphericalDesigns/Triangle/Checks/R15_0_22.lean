import SphericalDesigns.Triangle.Checks.R15_0_22.B00
import SphericalDesigns.Triangle.Checks.R15_0_22.B01
import SphericalDesigns.Triangle.Checks.R15_0_22.B02
import SphericalDesigns.Triangle.Checks.R15_0_22.B03
import SphericalDesigns.Triangle.Checks.R15_0_22.B04
import SphericalDesigns.Triangle.Checks.R15_0_22.B05
import SphericalDesigns.Triangle.Checks.R15_0_22.B06
import SphericalDesigns.Triangle.Checks.R15_0_22.B07
import SphericalDesigns.Triangle.Checks.R15_0_22.B08
import SphericalDesigns.Triangle.Checks.R15_0_22.B09
import SphericalDesigns.Triangle.Checks.R15_0_22.B10
import SphericalDesigns.Triangle.Checks.R15_0_22.B11
import SphericalDesigns.Triangle.Checks.R15_0_22.B12
import SphericalDesigns.Triangle.Checks.R15_0_22.B13
import SphericalDesigns.Triangle.Checks.R15_0_22.B14
import SphericalDesigns.Triangle.Checks.R15_0_22.B15

namespace SphericalDesigns.Construction.Triangle.R15_0_22
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S15.sheet tables 1 K15_0_22.table 21 18 0 927 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S15.spec K15_0_22.table 18 21 :=
  validate (m:=21) (s:=18) S15.verified bank_checked S15.fit
    pieces jet_valid K15_0_22.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R15_0_22

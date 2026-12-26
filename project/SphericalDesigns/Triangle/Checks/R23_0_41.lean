import SphericalDesigns.Triangle.Checks.R23_0_41.B00
import SphericalDesigns.Triangle.Checks.R23_0_41.B01
import SphericalDesigns.Triangle.Checks.R23_0_41.B02
import SphericalDesigns.Triangle.Checks.R23_0_41.B03
import SphericalDesigns.Triangle.Checks.R23_0_41.B04
import SphericalDesigns.Triangle.Checks.R23_0_41.B05
import SphericalDesigns.Triangle.Checks.R23_0_41.B06
import SphericalDesigns.Triangle.Checks.R23_0_41.B07
import SphericalDesigns.Triangle.Checks.R23_0_41.B08
import SphericalDesigns.Triangle.Checks.R23_0_41.B09
import SphericalDesigns.Triangle.Checks.R23_0_41.B10
import SphericalDesigns.Triangle.Checks.R23_0_41.B11
import SphericalDesigns.Triangle.Checks.R23_0_41.B12
import SphericalDesigns.Triangle.Checks.R23_0_41.B13
import SphericalDesigns.Triangle.Checks.R23_0_41.B14
import SphericalDesigns.Triangle.Checks.R23_0_41.B15

namespace SphericalDesigns.Construction.Triangle.R23_0_41
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S23.sheet tables 1 K23_0_41.table 40 40 0 916 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S23.spec K23_0_41.table 40 40 :=
  validate (m:=40) (s:=40) S23.verified bank_checked S23.fit
    pieces jet_valid K23_0_41.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R23_0_41

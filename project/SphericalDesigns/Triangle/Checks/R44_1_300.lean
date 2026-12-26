import SphericalDesigns.Triangle.Checks.R44_1_300.B00
import SphericalDesigns.Triangle.Checks.R44_1_300.B01
import SphericalDesigns.Triangle.Checks.R44_1_300.B02
import SphericalDesigns.Triangle.Checks.R44_1_300.B03
import SphericalDesigns.Triangle.Checks.R44_1_300.B04
import SphericalDesigns.Triangle.Checks.R44_1_300.B05
import SphericalDesigns.Triangle.Checks.R44_1_300.B06
import SphericalDesigns.Triangle.Checks.R44_1_300.B07
import SphericalDesigns.Triangle.Checks.R44_1_300.B08
import SphericalDesigns.Triangle.Checks.R44_1_300.B09
import SphericalDesigns.Triangle.Checks.R44_1_300.B10
import SphericalDesigns.Triangle.Checks.R44_1_300.B11
import SphericalDesigns.Triangle.Checks.R44_1_300.B12
import SphericalDesigns.Triangle.Checks.R44_1_300.B13
import SphericalDesigns.Triangle.Checks.R44_1_300.B14
import SphericalDesigns.Triangle.Checks.R44_1_300.B15

namespace SphericalDesigns.Construction.Triangle.R44_1_300
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S44.sheet tables 3 K44_1_300.table 299 287 0 937 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S44.spec K44_1_300.table 287 299 :=
  validate (m:=299) (s:=287) S44.verified bank_checked S44.fit
    pieces jet_valid K44_1_300.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R44_1_300

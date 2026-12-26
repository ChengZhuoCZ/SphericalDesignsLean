import SphericalDesigns.Triangle.Checks.R44_0_287.B00
import SphericalDesigns.Triangle.Checks.R44_0_287.B01
import SphericalDesigns.Triangle.Checks.R44_0_287.B02
import SphericalDesigns.Triangle.Checks.R44_0_287.B03
import SphericalDesigns.Triangle.Checks.R44_0_287.B04
import SphericalDesigns.Triangle.Checks.R44_0_287.B05
import SphericalDesigns.Triangle.Checks.R44_0_287.B06
import SphericalDesigns.Triangle.Checks.R44_0_287.B07
import SphericalDesigns.Triangle.Checks.R44_0_287.B08
import SphericalDesigns.Triangle.Checks.R44_0_287.B09
import SphericalDesigns.Triangle.Checks.R44_0_287.B10
import SphericalDesigns.Triangle.Checks.R44_0_287.B11
import SphericalDesigns.Triangle.Checks.R44_0_287.B12
import SphericalDesigns.Triangle.Checks.R44_0_287.B13
import SphericalDesigns.Triangle.Checks.R44_0_287.B14
import SphericalDesigns.Triangle.Checks.R44_0_287.B15

namespace SphericalDesigns.Construction.Triangle.R44_0_287
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S44.sheet tables 3 K44_0_287.table 286 286 0 938 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S44.spec K44_0_287.table 286 286 :=
  validate (m:=286) (s:=286) S44.verified bank_checked S44.fit
    pieces jet_valid K44_0_287.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R44_0_287

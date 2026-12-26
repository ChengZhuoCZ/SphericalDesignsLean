import SphericalDesigns.Triangle.Checks.R18_0_25.B00
import SphericalDesigns.Triangle.Checks.R18_0_25.B01
import SphericalDesigns.Triangle.Checks.R18_0_25.B02
import SphericalDesigns.Triangle.Checks.R18_0_25.B03
import SphericalDesigns.Triangle.Checks.R18_0_25.B04
import SphericalDesigns.Triangle.Checks.R18_0_25.B05
import SphericalDesigns.Triangle.Checks.R18_0_25.B06
import SphericalDesigns.Triangle.Checks.R18_0_25.B07
import SphericalDesigns.Triangle.Checks.R18_0_25.B08
import SphericalDesigns.Triangle.Checks.R18_0_25.B09
import SphericalDesigns.Triangle.Checks.R18_0_25.B10
import SphericalDesigns.Triangle.Checks.R18_0_25.B11
import SphericalDesigns.Triangle.Checks.R18_0_25.B12
import SphericalDesigns.Triangle.Checks.R18_0_25.B13
import SphericalDesigns.Triangle.Checks.R18_0_25.B14
import SphericalDesigns.Triangle.Checks.R18_0_25.B15

namespace SphericalDesigns.Construction.Triangle.R18_0_25
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S18.sheet tables 1 K18_0_25.table 24 24 0 924 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S18.spec K18_0_25.table 24 24 :=
  validate (m:=24) (s:=24) S18.verified bank_checked S18.fit
    pieces jet_valid K18_0_25.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R18_0_25

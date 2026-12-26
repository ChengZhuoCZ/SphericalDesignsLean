import SphericalDesigns.Triangle.Checks.R47_0_309.B00
import SphericalDesigns.Triangle.Checks.R47_0_309.B01
import SphericalDesigns.Triangle.Checks.R47_0_309.B02
import SphericalDesigns.Triangle.Checks.R47_0_309.B03
import SphericalDesigns.Triangle.Checks.R47_0_309.B04
import SphericalDesigns.Triangle.Checks.R47_0_309.B05
import SphericalDesigns.Triangle.Checks.R47_0_309.B06
import SphericalDesigns.Triangle.Checks.R47_0_309.B07
import SphericalDesigns.Triangle.Checks.R47_0_309.B08
import SphericalDesigns.Triangle.Checks.R47_0_309.B09
import SphericalDesigns.Triangle.Checks.R47_0_309.B10
import SphericalDesigns.Triangle.Checks.R47_0_309.B11
import SphericalDesigns.Triangle.Checks.R47_0_309.B12
import SphericalDesigns.Triangle.Checks.R47_0_309.B13
import SphericalDesigns.Triangle.Checks.R47_0_309.B14
import SphericalDesigns.Triangle.Checks.R47_0_309.B15

namespace SphericalDesigns.Construction.Triangle.R47_0_309
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S47.sheet tables 3 K47_0_309.table 308 308 0 927 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S47.spec K47_0_309.table 308 308 :=
  validate (m:=308) (s:=308) S47.verified bank_checked S47.fit
    pieces jet_valid K47_0_309.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R47_0_309

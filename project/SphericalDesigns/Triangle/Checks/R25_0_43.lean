import SphericalDesigns.Triangle.Checks.R25_0_43.B00
import SphericalDesigns.Triangle.Checks.R25_0_43.B01
import SphericalDesigns.Triangle.Checks.R25_0_43.B02
import SphericalDesigns.Triangle.Checks.R25_0_43.B03
import SphericalDesigns.Triangle.Checks.R25_0_43.B04
import SphericalDesigns.Triangle.Checks.R25_0_43.B05
import SphericalDesigns.Triangle.Checks.R25_0_43.B06
import SphericalDesigns.Triangle.Checks.R25_0_43.B07
import SphericalDesigns.Triangle.Checks.R25_0_43.B08
import SphericalDesigns.Triangle.Checks.R25_0_43.B09
import SphericalDesigns.Triangle.Checks.R25_0_43.B10
import SphericalDesigns.Triangle.Checks.R25_0_43.B11
import SphericalDesigns.Triangle.Checks.R25_0_43.B12
import SphericalDesigns.Triangle.Checks.R25_0_43.B13
import SphericalDesigns.Triangle.Checks.R25_0_43.B14
import SphericalDesigns.Triangle.Checks.R25_0_43.B15

namespace SphericalDesigns.Construction.Triangle.R25_0_43
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S25.sheet tables 1 K25_0_43.table 42 42 0 915 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S25.spec K25_0_43.table 42 42 :=
  validate (m:=42) (s:=42) S25.verified bank_checked S25.fit
    pieces jet_valid K25_0_43.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R25_0_43

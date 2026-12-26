import SphericalDesigns.Triangle.Checks.R38_0_187.B00
import SphericalDesigns.Triangle.Checks.R38_0_187.B01
import SphericalDesigns.Triangle.Checks.R38_0_187.B02
import SphericalDesigns.Triangle.Checks.R38_0_187.B03
import SphericalDesigns.Triangle.Checks.R38_0_187.B04
import SphericalDesigns.Triangle.Checks.R38_0_187.B05
import SphericalDesigns.Triangle.Checks.R38_0_187.B06
import SphericalDesigns.Triangle.Checks.R38_0_187.B07
import SphericalDesigns.Triangle.Checks.R38_0_187.B08
import SphericalDesigns.Triangle.Checks.R38_0_187.B09
import SphericalDesigns.Triangle.Checks.R38_0_187.B10
import SphericalDesigns.Triangle.Checks.R38_0_187.B11
import SphericalDesigns.Triangle.Checks.R38_0_187.B12
import SphericalDesigns.Triangle.Checks.R38_0_187.B13
import SphericalDesigns.Triangle.Checks.R38_0_187.B14

namespace SphericalDesigns.Construction.Triangle.R38_0_187
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S38.sheet tables 2 K38_0_187.table 186 166 0 853 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S38.spec K38_0_187.table 166 186 :=
  validate (m:=186) (s:=166) S38.verified bank_checked S38.fit
    pieces jet_valid K38_0_187.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R38_0_187

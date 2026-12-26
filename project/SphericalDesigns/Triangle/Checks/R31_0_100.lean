import SphericalDesigns.Triangle.Checks.R31_0_100.B00
import SphericalDesigns.Triangle.Checks.R31_0_100.B01
import SphericalDesigns.Triangle.Checks.R31_0_100.B02
import SphericalDesigns.Triangle.Checks.R31_0_100.B03
import SphericalDesigns.Triangle.Checks.R31_0_100.B04
import SphericalDesigns.Triangle.Checks.R31_0_100.B05
import SphericalDesigns.Triangle.Checks.R31_0_100.B06
import SphericalDesigns.Triangle.Checks.R31_0_100.B07
import SphericalDesigns.Triangle.Checks.R31_0_100.B08
import SphericalDesigns.Triangle.Checks.R31_0_100.B09
import SphericalDesigns.Triangle.Checks.R31_0_100.B10
import SphericalDesigns.Triangle.Checks.R31_0_100.B11
import SphericalDesigns.Triangle.Checks.R31_0_100.B12
import SphericalDesigns.Triangle.Checks.R31_0_100.B13
import SphericalDesigns.Triangle.Checks.R31_0_100.B14

namespace SphericalDesigns.Construction.Triangle.R31_0_100
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S31.sheet tables 2 K31_0_100.table 99 86 0 893 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S31.spec K31_0_100.table 86 99 :=
  validate (m:=99) (s:=86) S31.verified bank_checked S31.fit
    pieces jet_valid K31_0_100.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R31_0_100

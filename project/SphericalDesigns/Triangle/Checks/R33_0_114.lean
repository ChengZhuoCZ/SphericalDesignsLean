import SphericalDesigns.Triangle.Checks.R33_0_114.B00
import SphericalDesigns.Triangle.Checks.R33_0_114.B01
import SphericalDesigns.Triangle.Checks.R33_0_114.B02
import SphericalDesigns.Triangle.Checks.R33_0_114.B03
import SphericalDesigns.Triangle.Checks.R33_0_114.B04
import SphericalDesigns.Triangle.Checks.R33_0_114.B05
import SphericalDesigns.Triangle.Checks.R33_0_114.B06
import SphericalDesigns.Triangle.Checks.R33_0_114.B07
import SphericalDesigns.Triangle.Checks.R33_0_114.B08
import SphericalDesigns.Triangle.Checks.R33_0_114.B09
import SphericalDesigns.Triangle.Checks.R33_0_114.B10
import SphericalDesigns.Triangle.Checks.R33_0_114.B11
import SphericalDesigns.Triangle.Checks.R33_0_114.B12
import SphericalDesigns.Triangle.Checks.R33_0_114.B13
import SphericalDesigns.Triangle.Checks.R33_0_114.B14

namespace SphericalDesigns.Construction.Triangle.R33_0_114
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S33.sheet tables 2 K33_0_114.table 113 114 0 879 :=
  (append (append (append B00.ok (append B01.ok B02.ok)) (append (append B03.ok B04.ok) (append B05.ok B06.ok))) (append (append (append B07.ok B08.ok) (append B09.ok B10.ok)) (append (append B11.ok B12.ok) (append B13.ok B14.ok))))

theorem check : Verified S33.spec K33_0_114.table 114 113 :=
  validate (m:=113) (s:=114) S33.verified bank_checked S33.fit
    pieces jet_valid K33_0_114.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R33_0_114

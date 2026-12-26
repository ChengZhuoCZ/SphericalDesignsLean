import SphericalDesigns.Triangle.Checks.R00_0_1.B00
import SphericalDesigns.Triangle.Checks.R00_0_1.B01
import SphericalDesigns.Triangle.Checks.R00_0_1.B02
import SphericalDesigns.Triangle.Checks.R00_0_1.B03
import SphericalDesigns.Triangle.Checks.R00_0_1.B04
import SphericalDesigns.Triangle.Checks.R00_0_1.B05
import SphericalDesigns.Triangle.Checks.R00_0_1.B06
import SphericalDesigns.Triangle.Checks.R00_0_1.B07
import SphericalDesigns.Triangle.Checks.R00_0_1.B08
import SphericalDesigns.Triangle.Checks.R00_0_1.B09
import SphericalDesigns.Triangle.Checks.R00_0_1.B10
import SphericalDesigns.Triangle.Checks.R00_0_1.B11
import SphericalDesigns.Triangle.Checks.R00_0_1.B12
import SphericalDesigns.Triangle.Checks.R00_0_1.B13
import SphericalDesigns.Triangle.Checks.R00_0_1.B14
import SphericalDesigns.Triangle.Checks.R00_0_1.B15

namespace SphericalDesigns.Construction.Triangle.R00_0_1
open Gram Moments
noncomputable section
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem run : Run S00.sheet tables 0 K00_0_1.table 0 0 0 936 :=
  (append (append (append (append B00.ok B01.ok) (append B02.ok B03.ok)) (append (append B04.ok B05.ok) (append B06.ok B07.ok))) (append (append (append B08.ok B09.ok) (append B10.ok B11.ok)) (append (append B12.ok B13.ok) (append B14.ok B15.ok))))

theorem check : Verified S00.spec K00_0_1.table 0 0 :=
  validate (m:=0) (s:=0) S00.verified bank_checked S00.fit
    pieces jet_valid K00_0_1.size (by decide) run

end
end SphericalDesigns.Construction.Triangle.R00_0_1

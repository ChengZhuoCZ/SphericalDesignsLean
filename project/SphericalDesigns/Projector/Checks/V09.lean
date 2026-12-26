import SphericalDesigns.Projector.Checks.V09.B000
import SphericalDesigns.Projector.Checks.V09.B032
import SphericalDesigns.Projector.Checks.V09.B064
import SphericalDesigns.Projector.Checks.V09.B096
import SphericalDesigns.Projector.Checks.V09.B128
import SphericalDesigns.Projector.Checks.V09.B160
import SphericalDesigns.Projector.Checks.V09.B192
import SphericalDesigns.Projector.Checks.V09.B224
import SphericalDesigns.Projector.Checks.V09.B256
import SphericalDesigns.Projector.Checks.V09.B288
import SphericalDesigns.Projector.Checks.V09.B320
import SphericalDesigns.Projector.Checks.V09.B352
import SphericalDesigns.Projector.Checks.V09.B384
import SphericalDesigns.Projector.Checks.V09.B416
import SphericalDesigns.Projector.Checks.V09.B448
import SphericalDesigns.Projector.Checks.V09.B480
import SphericalDesigns.Projector.Checks.V09.B512

namespace SphericalDesigns.Construction.Projector
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable section

namespace V09
theorem passed : Placed 9 Multipliers.H09.table limits := placed (two (two (two (two B000.done B032.done) (two B064.done B096.done)) (two (two B128.done B160.done) (two B192.done B224.done))) (two (two (two B256.done B288.done) (two B320.done B352.done)) (two (two B384.done B416.done) (two B448.done (two B480.done B512.done)))))
end V09
end
end SphericalDesigns.Construction.Projector

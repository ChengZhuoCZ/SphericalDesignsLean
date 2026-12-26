import SphericalDesigns.Projector.Checks.V00.B000
import SphericalDesigns.Projector.Checks.V00.B032
import SphericalDesigns.Projector.Checks.V00.B064
import SphericalDesigns.Projector.Checks.V00.B096
import SphericalDesigns.Projector.Checks.V00.B128
import SphericalDesigns.Projector.Checks.V00.B160
import SphericalDesigns.Projector.Checks.V00.B192
import SphericalDesigns.Projector.Checks.V00.B224
import SphericalDesigns.Projector.Checks.V00.B256
import SphericalDesigns.Projector.Checks.V00.B288
import SphericalDesigns.Projector.Checks.V00.B320
import SphericalDesigns.Projector.Checks.V00.B352
import SphericalDesigns.Projector.Checks.V00.B384
import SphericalDesigns.Projector.Checks.V00.B416
import SphericalDesigns.Projector.Checks.V00.B448
import SphericalDesigns.Projector.Checks.V00.B480
import SphericalDesigns.Projector.Checks.V00.B512

namespace SphericalDesigns.Construction.Projector
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable section

namespace V00
theorem passed : Placed 0 Multipliers.H00.table limits := placed (two (two (two (two B000.done B032.done) (two B064.done B096.done)) (two (two B128.done B160.done) (two B192.done B224.done))) (two (two (two B256.done B288.done) (two B320.done B352.done)) (two (two B384.done B416.done) (two B448.done (two B480.done B512.done)))))
end V00
end
end SphericalDesigns.Construction.Projector

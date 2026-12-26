import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V10
import SphericalDesigns.Multipliers.Checks.H10

namespace SphericalDesigns.Construction.Projector.V10
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 10 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H10.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V10

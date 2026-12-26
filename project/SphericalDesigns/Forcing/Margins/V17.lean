import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V17
import SphericalDesigns.Multipliers.Checks.H17

namespace SphericalDesigns.Construction.Projector.V17
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 17 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H17.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V17

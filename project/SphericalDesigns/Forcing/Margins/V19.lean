import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V19
import SphericalDesigns.Multipliers.Checks.H19

namespace SphericalDesigns.Construction.Projector.V19
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 19 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H19.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V19

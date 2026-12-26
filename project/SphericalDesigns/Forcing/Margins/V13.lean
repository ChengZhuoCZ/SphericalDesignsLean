import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V13
import SphericalDesigns.Multipliers.Checks.H13

namespace SphericalDesigns.Construction.Projector.V13
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 13 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H13.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V13

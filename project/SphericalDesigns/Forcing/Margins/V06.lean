import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V06
import SphericalDesigns.Multipliers.Checks.H06

namespace SphericalDesigns.Construction.Projector.V06
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 6 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H06.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V06

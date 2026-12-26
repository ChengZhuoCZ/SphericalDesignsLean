import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V08
import SphericalDesigns.Multipliers.Checks.H08

namespace SphericalDesigns.Construction.Projector.V08
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 8 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H08.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V08

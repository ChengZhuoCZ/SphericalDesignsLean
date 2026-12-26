import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V07
import SphericalDesigns.Multipliers.Checks.H07

namespace SphericalDesigns.Construction.Projector.V07
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 7 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H07.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V07

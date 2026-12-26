import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V12
import SphericalDesigns.Multipliers.Checks.H12

namespace SphericalDesigns.Construction.Projector.V12
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 12 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H12.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V12

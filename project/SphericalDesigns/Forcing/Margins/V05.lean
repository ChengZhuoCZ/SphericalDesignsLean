import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V05
import SphericalDesigns.Multipliers.Checks.H05

namespace SphericalDesigns.Construction.Projector.V05
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 5 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H05.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V05

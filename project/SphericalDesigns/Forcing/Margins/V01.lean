import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V01
import SphericalDesigns.Multipliers.Checks.H01

namespace SphericalDesigns.Construction.Projector.V01
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 1 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H01.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V01

import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V14
import SphericalDesigns.Multipliers.Checks.H14

namespace SphericalDesigns.Construction.Projector.V14
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 14 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H14.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V14

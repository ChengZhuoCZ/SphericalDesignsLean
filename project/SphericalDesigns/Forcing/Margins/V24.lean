import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V24
import SphericalDesigns.Multipliers.Checks.H24

namespace SphericalDesigns.Construction.Projector.V24
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 24 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H24.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V24

import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V16
import SphericalDesigns.Multipliers.Checks.H16

namespace SphericalDesigns.Construction.Projector.V16
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 16 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H16.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V16

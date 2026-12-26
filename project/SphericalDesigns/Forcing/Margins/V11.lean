import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V11
import SphericalDesigns.Multipliers.Checks.H11

namespace SphericalDesigns.Construction.Projector.V11
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 11 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H11.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V11

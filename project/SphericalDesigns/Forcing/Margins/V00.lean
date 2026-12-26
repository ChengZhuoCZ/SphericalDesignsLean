import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V00
import SphericalDesigns.Multipliers.Checks.H00

namespace SphericalDesigns.Construction.Projector.V00
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 0 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H00.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V00

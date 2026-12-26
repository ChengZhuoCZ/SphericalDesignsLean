import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V23
import SphericalDesigns.Multipliers.Checks.H23

namespace SphericalDesigns.Construction.Projector.V23
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 23 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H23.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V23

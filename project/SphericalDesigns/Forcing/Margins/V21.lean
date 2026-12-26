import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V21
import SphericalDesigns.Multipliers.Checks.H21

namespace SphericalDesigns.Construction.Projector.V21
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 21 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H21.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V21

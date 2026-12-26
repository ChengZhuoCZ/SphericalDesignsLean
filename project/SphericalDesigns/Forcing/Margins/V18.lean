import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V18
import SphericalDesigns.Multipliers.Checks.H18

namespace SphericalDesigns.Construction.Projector.V18
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 18 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H18.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V18

import SphericalDesigns.Forcing.Limits
import SphericalDesigns.Projector.Data.V04
import SphericalDesigns.Multipliers.Checks.H04

namespace SphericalDesigns.Construction.Projector.V04
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem space : Forcing.Physical 4 limits pitch := by decide +kernel
theorem middle : Forcing.Middle Multipliers.H04.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V04

import SphericalDesigns.Forcing.Reflection
import SphericalDesigns.Projector.Data.V09
import SphericalDesigns.Multipliers.Checks.H09

namespace SphericalDesigns.Construction.Projector.V09
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem checked_flip : Forcing.Reflected Multipliers.H09.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V09

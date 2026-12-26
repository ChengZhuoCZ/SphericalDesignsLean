import SphericalDesigns.Forcing.Reflection
import SphericalDesigns.Projector.Data.V17
import SphericalDesigns.Multipliers.Checks.H17

namespace SphericalDesigns.Construction.Projector.V17
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem checked_flip : Forcing.Reflected Multipliers.H17.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V17

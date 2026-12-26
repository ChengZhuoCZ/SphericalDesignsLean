import SphericalDesigns.Forcing.Reflection
import SphericalDesigns.Projector.Data.V16
import SphericalDesigns.Multipliers.Checks.H16

namespace SphericalDesigns.Construction.Projector.V16
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem checked_flip : Forcing.Reflected Multipliers.H16.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V16

import SphericalDesigns.Forcing.Reflection
import SphericalDesigns.Projector.Data.V01
import SphericalDesigns.Multipliers.Checks.H01

namespace SphericalDesigns.Construction.Projector.V01
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem checked_flip : Forcing.Reflected Multipliers.H01.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V01

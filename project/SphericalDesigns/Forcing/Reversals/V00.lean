import SphericalDesigns.Forcing.Reflection
import SphericalDesigns.Projector.Data.V00
import SphericalDesigns.Multipliers.Checks.H00

namespace SphericalDesigns.Construction.Projector.V00
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem checked_flip : Forcing.Reflected Multipliers.H00.table := by decide +kernel

end SphericalDesigns.Construction.Projector.V00

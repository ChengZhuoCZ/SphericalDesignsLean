import SphericalDesigns.Forcing.Table
import SphericalDesigns.Projector.Data.V00
import SphericalDesigns.Multipliers.Checks.H00

namespace SphericalDesigns.Construction.Projector.V00
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem stored : Forcing.Stored 0 pitch limits := by decide +kernel

end SphericalDesigns.Construction.Projector.V00

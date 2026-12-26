import SphericalDesigns.Forcing.Table
import SphericalDesigns.Projector.Data.V10
import SphericalDesigns.Multipliers.Checks.H10

namespace SphericalDesigns.Construction.Projector.V10
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem stored : Forcing.Stored 10 pitch limits := by decide +kernel

end SphericalDesigns.Construction.Projector.V10

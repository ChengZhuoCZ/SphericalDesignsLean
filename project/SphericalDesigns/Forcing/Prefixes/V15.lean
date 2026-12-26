import SphericalDesigns.Forcing.Table
import SphericalDesigns.Projector.Data.V15
import SphericalDesigns.Multipliers.Checks.H15

namespace SphericalDesigns.Construction.Projector.V15
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem stored : Forcing.Stored 15 pitch limits := by decide +kernel

end SphericalDesigns.Construction.Projector.V15

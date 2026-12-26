import SphericalDesigns.Forcing.Table
import SphericalDesigns.Projector.Data.V23
import SphericalDesigns.Multipliers.Checks.H23

namespace SphericalDesigns.Construction.Projector.V23
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem stored : Forcing.Stored 23 pitch limits := by decide +kernel

end SphericalDesigns.Construction.Projector.V23

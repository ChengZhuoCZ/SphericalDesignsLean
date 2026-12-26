import SphericalDesigns.Forcing.Table
import SphericalDesigns.Projector.Data.V02
import SphericalDesigns.Multipliers.Checks.H02

namespace SphericalDesigns.Construction.Projector.V02
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem stored : Forcing.Stored 2 pitch limits := by decide +kernel

end SphericalDesigns.Construction.Projector.V02

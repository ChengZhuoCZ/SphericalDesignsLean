import SphericalDesigns.Forcing.Table
import SphericalDesigns.Projector.Data.V11
import SphericalDesigns.Multipliers.Checks.H11

namespace SphericalDesigns.Construction.Projector.V11
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem stored : Forcing.Stored 11 pitch limits := by decide +kernel

end SphericalDesigns.Construction.Projector.V11

import SphericalDesigns.Forcing.Table
import SphericalDesigns.Projector.Data.V04
import SphericalDesigns.Multipliers.Checks.H04

namespace SphericalDesigns.Construction.Projector.V04
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem stored : Forcing.Stored 4 pitch limits := by decide +kernel

end SphericalDesigns.Construction.Projector.V04

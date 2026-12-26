import SphericalDesigns.Forcing.Table
import SphericalDesigns.Projector.Data.V22
import SphericalDesigns.Multipliers.Checks.H22

namespace SphericalDesigns.Construction.Projector.V22
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem stored : Forcing.Stored 22 pitch limits := by decide +kernel

end SphericalDesigns.Construction.Projector.V22

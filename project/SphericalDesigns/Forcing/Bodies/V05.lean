import SphericalDesigns.Forcing.Body
import SphericalDesigns.Projector.Data.V05
import SphericalDesigns.Multipliers.Checks.H05

namespace SphericalDesigns.Construction.Projector.V05
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem covered : Forcing.Covered Multipliers.H05.table limits pitch := by decide +kernel

end SphericalDesigns.Construction.Projector.V05

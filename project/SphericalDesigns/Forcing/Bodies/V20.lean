import SphericalDesigns.Forcing.Body
import SphericalDesigns.Projector.Data.V20
import SphericalDesigns.Multipliers.Checks.H20

namespace SphericalDesigns.Construction.Projector.V20
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem covered : Forcing.Covered Multipliers.H20.table limits pitch := by decide +kernel

end SphericalDesigns.Construction.Projector.V20

import SphericalDesigns.Forcing.Body
import SphericalDesigns.Projector.Data.V21
import SphericalDesigns.Multipliers.Checks.H21

namespace SphericalDesigns.Construction.Projector.V21
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem covered : Forcing.Covered Multipliers.H21.table limits pitch := by decide +kernel

end SphericalDesigns.Construction.Projector.V21

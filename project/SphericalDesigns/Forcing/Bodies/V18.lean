import SphericalDesigns.Forcing.Body
import SphericalDesigns.Projector.Data.V18
import SphericalDesigns.Multipliers.Checks.H18

namespace SphericalDesigns.Construction.Projector.V18
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem covered : Forcing.Covered Multipliers.H18.table limits pitch := by decide +kernel

end SphericalDesigns.Construction.Projector.V18

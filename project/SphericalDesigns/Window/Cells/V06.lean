import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V06
import SphericalDesigns.Forcing.Bodies.V06
import SphericalDesigns.Forcing.Reversals.V06
import SphericalDesigns.Forcing.Prefixes.V06
import SphericalDesigns.Forcing.Margins.V06
import SphericalDesigns.Forcing.Checks.V06

namespace SphericalDesigns.Construction.Projector.V06

theorem full : Window.Tables 6 Multipliers.H06.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V06

import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V08
import SphericalDesigns.Forcing.Bodies.V08
import SphericalDesigns.Forcing.Reversals.V08
import SphericalDesigns.Forcing.Prefixes.V08
import SphericalDesigns.Forcing.Margins.V08
import SphericalDesigns.Forcing.Checks.V08

namespace SphericalDesigns.Construction.Projector.V08

theorem full : Window.Tables 8 Multipliers.H08.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V08

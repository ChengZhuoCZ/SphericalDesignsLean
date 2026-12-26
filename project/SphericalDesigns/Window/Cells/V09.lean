import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V09
import SphericalDesigns.Forcing.Bodies.V09
import SphericalDesigns.Forcing.Reversals.V09
import SphericalDesigns.Forcing.Prefixes.V09
import SphericalDesigns.Forcing.Margins.V09
import SphericalDesigns.Forcing.Checks.V09

namespace SphericalDesigns.Construction.Projector.V09

theorem full : Window.Tables 9 Multipliers.H09.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V09

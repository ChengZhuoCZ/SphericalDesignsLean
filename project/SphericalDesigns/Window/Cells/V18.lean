import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V18
import SphericalDesigns.Forcing.Bodies.V18
import SphericalDesigns.Forcing.Reversals.V18
import SphericalDesigns.Forcing.Prefixes.V18
import SphericalDesigns.Forcing.Margins.V18
import SphericalDesigns.Forcing.Checks.V18

namespace SphericalDesigns.Construction.Projector.V18

theorem full : Window.Tables 18 Multipliers.H18.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V18

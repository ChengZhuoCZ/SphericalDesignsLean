import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V15
import SphericalDesigns.Forcing.Bodies.V15
import SphericalDesigns.Forcing.Reversals.V15
import SphericalDesigns.Forcing.Prefixes.V15
import SphericalDesigns.Forcing.Margins.V15
import SphericalDesigns.Forcing.Checks.V15

namespace SphericalDesigns.Construction.Projector.V15

theorem full : Window.Tables 15 Multipliers.H15.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V15

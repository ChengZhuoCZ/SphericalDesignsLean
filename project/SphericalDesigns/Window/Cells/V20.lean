import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V20
import SphericalDesigns.Forcing.Bodies.V20
import SphericalDesigns.Forcing.Reversals.V20
import SphericalDesigns.Forcing.Prefixes.V20
import SphericalDesigns.Forcing.Margins.V20
import SphericalDesigns.Forcing.Checks.V20

namespace SphericalDesigns.Construction.Projector.V20

theorem full : Window.Tables 20 Multipliers.H20.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V20

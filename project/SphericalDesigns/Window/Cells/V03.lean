import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V03
import SphericalDesigns.Forcing.Bodies.V03
import SphericalDesigns.Forcing.Reversals.V03
import SphericalDesigns.Forcing.Prefixes.V03
import SphericalDesigns.Forcing.Margins.V03
import SphericalDesigns.Forcing.Checks.V03

namespace SphericalDesigns.Construction.Projector.V03

theorem full : Window.Tables 3 Multipliers.H03.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V03

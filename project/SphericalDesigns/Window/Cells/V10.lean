import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V10
import SphericalDesigns.Forcing.Bodies.V10
import SphericalDesigns.Forcing.Reversals.V10
import SphericalDesigns.Forcing.Prefixes.V10
import SphericalDesigns.Forcing.Margins.V10
import SphericalDesigns.Forcing.Checks.V10

namespace SphericalDesigns.Construction.Projector.V10

theorem full : Window.Tables 10 Multipliers.H10.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V10

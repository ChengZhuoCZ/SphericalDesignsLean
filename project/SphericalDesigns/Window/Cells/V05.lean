import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V05
import SphericalDesigns.Forcing.Bodies.V05
import SphericalDesigns.Forcing.Reversals.V05
import SphericalDesigns.Forcing.Prefixes.V05
import SphericalDesigns.Forcing.Margins.V05
import SphericalDesigns.Forcing.Checks.V05

namespace SphericalDesigns.Construction.Projector.V05

theorem full : Window.Tables 5 Multipliers.H05.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V05

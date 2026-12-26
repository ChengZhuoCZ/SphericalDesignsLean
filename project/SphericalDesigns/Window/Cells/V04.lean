import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V04
import SphericalDesigns.Forcing.Bodies.V04
import SphericalDesigns.Forcing.Reversals.V04
import SphericalDesigns.Forcing.Prefixes.V04
import SphericalDesigns.Forcing.Margins.V04
import SphericalDesigns.Forcing.Checks.V04

namespace SphericalDesigns.Construction.Projector.V04

theorem full : Window.Tables 4 Multipliers.H04.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V04

import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V21
import SphericalDesigns.Forcing.Bodies.V21
import SphericalDesigns.Forcing.Reversals.V21
import SphericalDesigns.Forcing.Prefixes.V21
import SphericalDesigns.Forcing.Margins.V21
import SphericalDesigns.Forcing.Checks.V21

namespace SphericalDesigns.Construction.Projector.V21

theorem full : Window.Tables 21 Multipliers.H21.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V21

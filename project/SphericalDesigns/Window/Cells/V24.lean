import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V24
import SphericalDesigns.Forcing.Bodies.V24
import SphericalDesigns.Forcing.Reversals.V24
import SphericalDesigns.Forcing.Prefixes.V24
import SphericalDesigns.Forcing.Margins.V24
import SphericalDesigns.Forcing.Checks.V24

namespace SphericalDesigns.Construction.Projector.V24

theorem full : Window.Tables 24 Multipliers.H24.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V24

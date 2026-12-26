import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V02
import SphericalDesigns.Forcing.Bodies.V02
import SphericalDesigns.Forcing.Reversals.V02
import SphericalDesigns.Forcing.Prefixes.V02
import SphericalDesigns.Forcing.Margins.V02
import SphericalDesigns.Forcing.Checks.V02

namespace SphericalDesigns.Construction.Projector.V02

theorem full : Window.Tables 2 Multipliers.H02.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V02

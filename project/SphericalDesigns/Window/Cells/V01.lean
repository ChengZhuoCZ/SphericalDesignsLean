import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V01
import SphericalDesigns.Forcing.Bodies.V01
import SphericalDesigns.Forcing.Reversals.V01
import SphericalDesigns.Forcing.Prefixes.V01
import SphericalDesigns.Forcing.Margins.V01
import SphericalDesigns.Forcing.Checks.V01

namespace SphericalDesigns.Construction.Projector.V01

theorem full : Window.Tables 1 Multipliers.H01.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V01

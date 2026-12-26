import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V07
import SphericalDesigns.Forcing.Bodies.V07
import SphericalDesigns.Forcing.Reversals.V07
import SphericalDesigns.Forcing.Prefixes.V07
import SphericalDesigns.Forcing.Margins.V07
import SphericalDesigns.Forcing.Checks.V07

namespace SphericalDesigns.Construction.Projector.V07

theorem full : Window.Tables 7 Multipliers.H07.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V07

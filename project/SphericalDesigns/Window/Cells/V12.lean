import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V12
import SphericalDesigns.Forcing.Bodies.V12
import SphericalDesigns.Forcing.Reversals.V12
import SphericalDesigns.Forcing.Prefixes.V12
import SphericalDesigns.Forcing.Margins.V12
import SphericalDesigns.Forcing.Checks.V12

namespace SphericalDesigns.Construction.Projector.V12

theorem full : Window.Tables 12 Multipliers.H12.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V12

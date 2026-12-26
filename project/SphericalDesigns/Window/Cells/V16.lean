import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V16
import SphericalDesigns.Forcing.Bodies.V16
import SphericalDesigns.Forcing.Reversals.V16
import SphericalDesigns.Forcing.Prefixes.V16
import SphericalDesigns.Forcing.Margins.V16
import SphericalDesigns.Forcing.Checks.V16

namespace SphericalDesigns.Construction.Projector.V16

theorem full : Window.Tables 16 Multipliers.H16.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V16

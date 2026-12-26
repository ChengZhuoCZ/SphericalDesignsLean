import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V23
import SphericalDesigns.Forcing.Bodies.V23
import SphericalDesigns.Forcing.Reversals.V23
import SphericalDesigns.Forcing.Prefixes.V23
import SphericalDesigns.Forcing.Margins.V23
import SphericalDesigns.Forcing.Checks.V23

namespace SphericalDesigns.Construction.Projector.V23

theorem full : Window.Tables 23 Multipliers.H23.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V23

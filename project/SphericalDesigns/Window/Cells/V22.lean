import SphericalDesigns.Window.Invariant
import SphericalDesigns.Projector.Checks.V22
import SphericalDesigns.Forcing.Bodies.V22
import SphericalDesigns.Forcing.Reversals.V22
import SphericalDesigns.Forcing.Prefixes.V22
import SphericalDesigns.Forcing.Margins.V22
import SphericalDesigns.Forcing.Checks.V22

namespace SphericalDesigns.Construction.Projector.V22

theorem full : Window.Tables 22 Multipliers.H22.table limits pitch :=
  ⟨profile,stored,space,middle,checked_flip,covered,passed⟩

end SphericalDesigns.Construction.Projector.V22

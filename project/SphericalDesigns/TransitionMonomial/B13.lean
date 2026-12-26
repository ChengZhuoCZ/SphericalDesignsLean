import SphericalDesigns.TransitionBox.B13
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra13 :∀d:Fin 126,(atRing grid13 d).monomialCell (mass0 13 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

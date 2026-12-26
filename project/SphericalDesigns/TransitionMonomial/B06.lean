import SphericalDesigns.TransitionBox.B06
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra06 :∀d:Fin 126,(atRing grid06 d).monomialCell (mass0 6 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

import SphericalDesigns.TransitionBox.B05
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra05 :∀d:Fin 126,(atRing grid05 d).monomialCell (mass0 5 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

import SphericalDesigns.TransitionBox.B15
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra15 :∀d:Fin 126,(atRing grid15 d).monomialCell (mass0 15 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

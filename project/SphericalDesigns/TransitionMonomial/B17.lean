import SphericalDesigns.TransitionBox.B17
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra17 :∀d:Fin 126,(atRing grid17 d).monomialCell (mass0 17 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

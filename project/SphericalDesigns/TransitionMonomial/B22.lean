import SphericalDesigns.TransitionBox.B22
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra22 :∀d:Fin 126,(atRing grid22 d).monomialCell (mass0 22 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

import SphericalDesigns.TransitionBox.B19
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra19 :∀d:Fin 126,(atRing grid19 d).monomialCell (mass0 19 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

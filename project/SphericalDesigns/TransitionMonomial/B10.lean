import SphericalDesigns.TransitionBox.B10
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra10 :∀d:Fin 126,(atRing grid10 d).monomialCell (mass0 10 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

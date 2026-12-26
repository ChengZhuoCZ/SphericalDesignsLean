import SphericalDesigns.TransitionBox.B01
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra01 :∀d:Fin 126,(atRing grid01 d).monomialCell (mass0 1 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

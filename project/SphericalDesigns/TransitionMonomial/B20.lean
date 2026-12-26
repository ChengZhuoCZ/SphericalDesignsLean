import SphericalDesigns.TransitionBox.B20
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra20 :∀d:Fin 126,(atRing grid20 d).monomialCell (mass0 20 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

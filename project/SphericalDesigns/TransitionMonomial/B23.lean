import SphericalDesigns.TransitionBox.B23
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra23 :∀d:Fin 126,(atRing grid23 d).monomialCell (mass0 23 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

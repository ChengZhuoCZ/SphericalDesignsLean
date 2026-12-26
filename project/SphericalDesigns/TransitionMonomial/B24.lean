import SphericalDesigns.TransitionBox.B24
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra24 :∀d:Fin 126,(atRing grid24 d).monomialCell (mass0 24 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

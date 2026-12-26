import SphericalDesigns.TransitionBox.B09
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra09 :∀d:Fin 126,(atRing grid09 d).monomialCell (mass0 9 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

import SphericalDesigns.TransitionBox.B21
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra21 :∀d:Fin 126,(atRing grid21 d).monomialCell (mass0 21 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

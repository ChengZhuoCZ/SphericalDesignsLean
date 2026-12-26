import SphericalDesigns.TransitionBox.B00
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra00 :∀d:Fin 126,(atRing grid00 d).monomialCell (mass0 0 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

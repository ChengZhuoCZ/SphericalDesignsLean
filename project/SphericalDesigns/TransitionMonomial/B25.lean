import SphericalDesigns.TransitionBox.B25
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra25 :∀d:Fin 126,(atRing grid25 d).monomialCell (mass0 25 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

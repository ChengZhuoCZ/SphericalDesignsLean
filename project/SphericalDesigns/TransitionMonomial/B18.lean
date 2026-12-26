import SphericalDesigns.TransitionBox.B18
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra18 :∀d:Fin 126,(atRing grid18 d).monomialCell (mass0 18 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

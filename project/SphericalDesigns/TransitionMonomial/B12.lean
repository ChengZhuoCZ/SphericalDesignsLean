import SphericalDesigns.TransitionBox.B12
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra12 :∀d:Fin 126,(atRing grid12 d).monomialCell (mass0 12 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

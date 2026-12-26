import SphericalDesigns.TransitionBox.B02
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra02 :∀d:Fin 126,(atRing grid02 d).monomialCell (mass0 2 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

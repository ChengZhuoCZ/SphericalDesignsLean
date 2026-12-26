import SphericalDesigns.TransitionBox.B11
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra11 :∀d:Fin 126,(atRing grid11 d).monomialCell (mass0 11 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

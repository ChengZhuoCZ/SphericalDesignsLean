import SphericalDesigns.TransitionBox.B03
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra03 :∀d:Fin 126,(atRing grid03 d).monomialCell (mass0 3 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

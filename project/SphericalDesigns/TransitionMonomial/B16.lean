import SphericalDesigns.TransitionBox.B16
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra16 :∀d:Fin 126,(atRing grid16 d).monomialCell (mass0 16 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

import SphericalDesigns.TransitionBox.B14
import SphericalDesigns.TransitionMonomials
namespace SphericalDesigns.Construction.Transition.Geom.Tables
set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem extra14 :∀d:Fin 126,(atRing grid14 d).monomialCell (mass0 14 d) d:=by decide +kernel
end SphericalDesigns.Construction.Transition.Geom.Tables

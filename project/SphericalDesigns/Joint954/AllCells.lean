import SphericalDesigns.Joint954.Cells00
import SphericalDesigns.Joint954.Cells01
import SphericalDesigns.Joint954.Cells02
import SphericalDesigns.Joint954.Cells03
import SphericalDesigns.Joint954.Cells04
import SphericalDesigns.Joint954.Cells05
import SphericalDesigns.Joint954.Cells06
import SphericalDesigns.Joint954.Cells07
import SphericalDesigns.Joint954.Cells08
import SphericalDesigns.Joint954.Cells09
import SphericalDesigns.Joint954.Cells10
import SphericalDesigns.Joint954.Cells11
import SphericalDesigns.Joint954.Cells12
import SphericalDesigns.Joint954.Cells13
import SphericalDesigns.Joint954.Cells14
import SphericalDesigns.SourceSolve954.AdjointHankel
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem all_cells(c:Bool)(n:Fin 15):bank c n.val<(2^104:Nat)^125 ∧ ∀i:Fin 125, |cf c n.val i.val|≤2^42 ∧ cf c n.val i.val=dig (bank c n.val) i.val:=by
 have converter (v:ℤ):(v.natAbs≤2^42) ↔ |v|≤(2:ℤ)^42:=by rw[Int.abs_eq_natAbs];exact_mod_cast Iff.rfl
 have vals:(bank c n.val<(2^104:Nat)^125 ∧ ∀i:Fin 125,(cf c n.val i.val).natAbs≤2^42 ∧ cf c n.val i.val=dig (bank c n.val) i.val):=by
  fin_cases n
  · exact cells0 c
  · exact cells1 c
  · exact cells2 c
  · exact cells3 c
  · exact cells4 c
  · exact cells5 c
  · exact cells6 c
  · exact cells7 c
  · exact cells8 c
  · exact cells9 c
  · exact cells10 c
  · exact cells11 c
  · exact cells12 c
  · exact cells13 c
  · exact cells14 c
 exact ⟨vals.1,fun i=>⟨(converter _).1 ((vals.2 i).1),(vals.2 i).2⟩⟩
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954

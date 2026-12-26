import SphericalDesigns.Box954.Dual.Rows
import SphericalDesigns.SourceSolve954.Adjoint
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Finset Real Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 65536
/-- The global inverse is applied to one entire two-port exterior vector.
Hence all 116 dual rows may be evaluated on this very same solution. In
particular there is no hidden choice of an independently extremizing source. -/
theorem on_same_solution (r:Fin 116)(a:RawRow)(h:Numeric r.val a)
 {u x:E 4}(eq:trueOperator 4 u=x):
 let w:=witness a.x a.y a.n a.s
 let z:=sr (decide (r.val<58)) (r.val%58) muls[r.val]!
 |rowCL z u-rowCL (wr w) x|≤(7/10^11+((wnum[r.val]!:ℝ)/10^12)*(421/10^9))*(295/100)*‖x‖:=by
 dsimp only
 let w:=witness a.x a.y a.n a.s
 let z:=sr (decide (r.val<58)) (r.val%58) muls[r.val]!
 have row:=verified_row r.val a h
 obtain ⟨R,he,eh,bd⟩:=adjoint_physical
   (p:=rowCL z) (q:=rowCL z) (v:=rowCL (wr w)) (a:=0) (by simp)
   row.2.1 row.1
 have restore:R x=u:=by
   rw[←eq];change (R*trueOperator 4) u=u;rw[eh];rfl
 specialize bd x;rw[restore] at bd
 simpa only[zero_add] using bd
#print axioms on_same_solution
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual

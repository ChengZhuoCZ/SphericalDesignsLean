import SphericalDesigns.Box954.FromCoordinates
import SphericalDesigns.Box954.PhysicalScan
import SphericalDesigns.Box954.Stencils
import SphericalDesigns.Box954.Dual.Rows
import SphericalDesigns.Box954.RowBudgets
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Kernel.Characteristic.Direct954 Joint954 SourceSolve
noncomputable section
set_option maxHeartbeats 1700000
namespace AtSite
variable (P:(j:Fin 504)→AtSite j)
def sharedForce (s:Bool)(i n:ℕ):ℝ:=yr P s i n+hr P s i n
/-- Distributivity for the existing finite scan. Its two contributions are
latitude and motion of the SAME set of vertices, not interval-valued controls. -/
lemma valAt_add(c d:ℕ)(μ:ℤ)(z:Array Nat)(f g:ℕ→ℕ→ℝ):
 valAt c d μ z (fun i n=>f i n+g i n)=valAt c d μ z f+valAt c d μ z g:=by
 unfold valAt realTotal;simp only[finite_sum,mul_add,sum_add_distrib]
lemma real_stencil (r:Fin 116)(row:FastDual.RawRow)(good:FastDual.Numeric r.val row)(s:Bool):
 let d:=r.val%58
 let c:=decide (r.val<58)
 let μ:=muls[r.val]!
 let W:=FastDual.witness row.x row.y row.n row.s
 let F:=fun (i:Fin (d+126))(k:Fin 15)=>sharedForce P s i.val k.val
 valAt (classIx c) d μ row.z (sharedForce P s)=
 (2^20*packet c d F-(μ:ℝ)*packet false 0 F)*10^12+
 2^20*∑i∈range 250,(W.w i:ℝ)*packet (sel i) (-1-(i%125:ℕ)) F:=by
 dsimp only
 have H:=(FastDual.verified_row r.val row good).2.2
 have mat:=finite_stencil (m:=r.val%58+126) (decide (r.val<58)) (r.val%58) muls[r.val]!
   (FastDual.witness row.x row.y row.n row.s) row.z (fun i k=>sharedForce P s i.val k.val)
   (fun j k=>H k j.val)
 convert mat using 1
 unfold valAt realTotal
 simp only[finite_sum]
theorem coupled_physical_tail(r:Fin 116)(row:FastDual.RawRow)(good:FastDual.Numeric r.val row)(s:Bool)
 (budget:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 let d:=r.val%58
 let c:=decide (r.val<58)
 let μ:=muls[r.val]!
 let W:=FastDual.witness row.x row.y row.n row.s
 let z:=closeLow (classIx c) d μ row.z s
 let F:=fun (i:Fin (d+126))(k:Fin 15)=>sharedForce P s i.val k.val
 let v:=(2^20*packet c d F-(μ:ℝ)*packet false 0 F)*10^12+
   2^20*∑i∈range 250,(W.w i:ℝ)*packet (sel i) (-1-(i%125:ℕ)) F
 (z.lo:ℝ)-z.mot≤v ∧ v≤(z.hi:ℝ)+z.mot:=by
 dsimp only
 rw[←real_stencil P r row good s]
 unfold sharedForce;rw[valAt_add]
 exact near_actual P _ _ _ _ s (Nat.mod_lt _ (by decide)) budget
#print axioms coupled_physical_tail
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

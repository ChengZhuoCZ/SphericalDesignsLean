import SphericalDesigns.Box954.SourceCaps
import SphericalDesigns.SourceSolve954.TotalTerms
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Complex Finset BoxFFT Kernel Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954.SourceSolve
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
def normCap(n:Fin 15):ℚ:=(caps[n.val]!:ℚ)/10^8
def edgeCap(n:Fin 15):ℚ:=(edgeCaps[n.val]!:ℚ)/10^12
def orderCharge(n:Fin 15):ℚ:=
 (2*Beta.Mhat (n.val+1)/(11*124^11)+250*(2/10^12))*normCap n
def reflectCharge(n:Fin 15):ℚ:=2*edgeCap n*normCap n
theorem narrowTail: (∑n:Fin 15,orderCharge n)+(∑n:Fin 15,reflectCharge n)+4/10^7<6/10^7:=by decide +kernel
/-- Uniform low-and-high frequency error joint in the actual graded caps. The
separately reserved boundary budget is for the half-open stencil under reflection. -/
theorem true_both_tails(c:Bool)(x:ℕ→ℤ→ℂ)
 (hx:∀b,16≤b→∀k,‖x b k‖≤(Beta.Bhat b:ℝ)/b.factorial)
 (cap:∀(n:Fin 15) k,‖x (n.val+1) k‖≤(normCap n:ℝ)):
 ‖((∑n:Fin 15,∑'k:ℤ,termKernel c n k*x (n.val+1) k)+
 totalConvolution c (Operator.realRatio 4) (fun b k=>x b (-k)))-
 (∑n:Fin 15,∑k∈retained 125,tabTerm c n k*x (n.val+1) k)‖+
 (∑n:Fin 15,(reflectCharge n:ℝ))<6/10^7:=by
 have ⟨ap,au,dd,_⟩:=Operator.true_parameters 4
 have th:=(complete_tail c ap.le au dd (fun b k=>x b (-k)) (fun b hb k=>hx b (by omega) (-k))).2
 have l : ‖(∑n:Fin 15,∑'k:ℤ,termKernel c n k*x (n.val+1) k)-
    (∑n:Fin 15,∑k∈retained 125,tabTerm c n k*x (n.val+1) k)‖≤∑n:Fin 15,(orderCharge n:ℝ):=by
  rw[←sum_sub_distrib]
  apply (norm_sum_le ..).trans;apply sum_le_sum;intro n _
  simpa only[orderCharge,Rat.cast_mul,Rat.cast_add,Rat.cast_div,Rat.cast_ofNat,Rat.cast_pow] using actual_term_action c n (x (n.val+1)) (cap n)
 have cert:= (Rat.cast_lt (K:=ℝ)).mpr narrowTail
 push_cast at cert;rw[add_sub_right_comm]
 have w:= (norm_add_le ..).trans_lt (add_lt_add_of_le_of_lt l th)
 linarith
#print axioms true_both_tails
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

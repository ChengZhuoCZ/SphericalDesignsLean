import SphericalDesigns.Box954.ExteriorSource
import SphericalDesigns.Box954.Ports.Physical
import SphericalDesigns.Box954.Ports.LinearBudget
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex Real Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1400000
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
lemma word_addPeriod (n:ℕ)(i:ℤ):wrapped P n (i+1009)=wrapped P n i:=by
 simp only[wrapped,Int.add_emod_right]
lemma motion_addPeriod (c:Bool)(j:ℤ):actualNL P c (j+1009)=actualNL P c j:=by
 have same:(fun b k=>wrapped P b (j+1009-k))=(fun b k=>wrapped P b (j-k)):=by
    funext b k;rw[show j+1009-k=(j-k)+1009 by ring,word_addPeriod]
 exact congrArg (fun x:ℕ→ℤ→ℂ=>
   (∑n:Fin 15,∑'k:ℤ,termKernel c n k*x (n.val+1) k)+
     totalConvolution c (Operator.realRatio 4) (fun b k=>x b (-k))) same
def negRepresentative(i:Node):ℤ:=if negbin i < -252 then negbin i+1009 else negbin i
lemma exterior_rep(i:Node): -252≤negRepresentative i ∧ negRepresentative i≤756 ∧
 (negRepresentative i<0 ∨ 503<negRepresentative i):=by
 have h:=smax i;unfold negRepresentative negbin;split_ifs <;>omega
theorem nonlinear_input (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖exteriorNL P‖≤(ext:ℝ):=by
 apply (pi_norm_le_iff_of_nonneg (by norm_num[ext])).mpr
 intro i
 have v:=exterior_rep i
 have a:=physical_exterior P total (sector i) (negRepresentative i) v.1 v.2.1 v.2.2
 have eq:actualNL P (sector i) (negRepresentative i)=actualNL P (sector i) (negbin i):=by
   unfold negRepresentative;split
   · exact motion_addPeriod P _ _
   · rfl
 rw[eq] at a
 change |sgn i*_|≤_
 rw[abs_mul,abs_sgn,one_mul];exact (Complex.abs_re_le_norm _).trans a.le
#print axioms nonlinear_input
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

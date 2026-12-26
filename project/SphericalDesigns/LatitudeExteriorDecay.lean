import SphericalDesigns.LatitudeGeneralSymbol
import SphericalDesigns.ExteriorTransfer
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset
noncomputable section
set_option maxHeartbeats 1500000
def amplC (r c:Bool):ℂ:=if r=c then 1 else if r then 2*I else I/2
def biasC (a:ℝ)(r c:Bool):ℝ:=if r=c then 0 else if r then -Real.cos (a/2) else Real.cos (a/2)
def exteriorJet (r c:Bool)(a:ℝ):Jets:=
 prodJet (exponentialJet (-Real.pi) 0)
   (mixJ (amplC r c/(Real.sin (a/2):ℂ)) (amplC r c/(Real.sin (a/2):ℂ)*(biasC a r c:ℂ))
     (waveJ (decide (r=c)) a (1/2)) (exponentialJet 0 0))
lemma exterior_chain (r c:Bool)(a:ℝ):chain (exteriorJet r c a):=prod_chain (exponential_chain (-π) 0)
   (mix_chain _ _ (wave_chain (decide (r=c)) a (1/2)) (exponential_chain 0 0))
lemma exterior_bound (r c:Bool){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))(j:ℕ)(x:ℝ):
    ‖exteriorJet r c a j x‖≤8*5^j:=by
  have amp:‖amplC r c‖≤2:=by cases r <;>cases c <;>norm_num[amplC,norm_div,norm_mul]
  have bias:‖(biasC a r c:ℂ)‖≤1:=by
    rw[Complex.norm_real,Real.norm_eq_abs];cases r <;>cases c <;>simp[biasC,abs_cos_le_one]
  let p:=amplC r c/(Real.sin (a/2):ℂ)
  have np:‖p‖≤4:=by
    unfold p;rw[norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (by linarith : 0<Real.sin (a/2))]
    exact (div_le_iff₀ (by linarith)).mpr (by linarith only[amp,dd])
  have nq:‖p*(biasC a r c:ℂ)‖≤4:=by rw[norm_mul];simpa using mul_le_mul np bias (norm_nonneg _) (by norm_num : 0≤(4:ℝ))
  have inside(i:ℕ):‖mixJ p (p*(biasC a r c:ℂ)) (waveJ (decide (r=c)) a (1/2)) (exponentialJet 0 0) i x‖≤8*a^i:=by
    have w:=wave_norm (decide (r=c)) a (1/2) x i;rw[abs_of_nonneg a0] at w
    have z:‖exponentialJet 0 0 i x‖≤a^i:=by rw[exponential_estimate,abs_zero];exact pow_le_pow_left₀ le_rfl a0 i
    have m:=mix_norm p (p*(biasC a r c:ℂ)) (waveJ (decide (r=c)) a (1/2)) (exponentialJet 0 0) i x
    exact m.trans (by linarith only[mul_le_mul np w (norm_nonneg _) (by norm_num:0≤(4:ℝ)),mul_le_mul nq z (norm_nonneg _) (by norm_num:0≤(4:ℝ))])
  have ph(i:ℕ):‖exponentialJet (-π) 0 i x‖≤1*π^i:=by rw[exponential_estimate,abs_neg,abs_of_pos pi_pos,one_mul]
  have main:=product_estimate (j:=j) (fun i _=>ph i)
    (fun i _=>inside i) zero_le_one (by norm_num:0≤(8:ℝ)) pi_pos.le a0
  simpa only[one_mul] using main.trans (by rw[one_mul];apply mul_le_mul_of_nonneg_left _ (by norm_num);exact pow_le_pow_left₀ (by positivity) (by linarith[a1,pi_lt_d4] : π+a≤5) _)
def exteriorActual (r c:Bool)(a x:ℝ):ℂ:=
  let phase:=Complex.exp (((-π*x:ℝ):ℂ)*I)
  let X:ℂ:=if c then 1 else 0
  let Y:ℂ:=if c then 0 else 1
  component r (twoInverse (1/2) (a*x) (a*x-a)
    (phase*reflected (1/2) (a*x) X Y) ((-phase)*reflected (1/2) (a*x-a) X Y))
/-- All four entries of the genuine exterior transfer, including the off-diagonal
cos(ar) signs and the changing half-latitude phase. -/
theorem exterior_ident (r c:Bool)(a x:ℝ)(dd:Real.sin (a/2)≠0):exteriorJet r c a 0 x=exteriorActual r c a x:=by
  have d:1/2*(a*x-(a*x-a))=a/2:=by ring
  have b:1/2*(a*x+(a*x-a))=a*(x-1/2):=by ring
  have raw:=rawExterior (r:=1/2) (u:=a*x) (p:=a*x-a) (by norm_num) (by rwa[d]) (Complex.exp (((-π*x:ℝ):ℂ)*I)) (if c then 1 else 0) (if c then 0 else 1)
  dsimp only at raw;unfold exteriorActual;dsimp only;rw[raw,d,b]
  unfold exteriorJet;rw[zero_prod];unfold mixJ;rw[wave_zero];unfold exponentialJet
  cases r <;>cases c <;>simp only[amplC,biasC,decide_true,decide_false,Bool.false_eq_true,reduceCtorEq,ite_false,ite_true,trigFn,component,pow_zero,one_mul,sub_zero,zero_mul,mul_zero,add_zero,zero_add,Complex.ofReal_zero,Complex.exp_zero,mul_one,neg_mul,Complex.ofReal_neg] <;>push_cast <;>ring
theorem exterior_decay (r c:Bool){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)){l:ℤ}(nz:l≠0):
    ‖combined l (pieces (exteriorJet r c a) 0)‖≤8*shapeR 5/(2*Real.pi*|(l:ℝ)|)^12:=
  general_decay (A:=8) (d:=5) (exterior_chain r c a) (by norm_num) (by norm_num) (fun _ _ j=>exterior_bound r c a0 a1 dd j _) nz
end
end SphericalDesigns.Construction.Latitude.Kernel

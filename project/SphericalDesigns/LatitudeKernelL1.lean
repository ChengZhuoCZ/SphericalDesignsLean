import SphericalDesigns.LatitudeKernelActual
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 2000000
lemma blend_norm {A:ℝ}{w:ℝ}{u v:ℂ}(hw:0≤w ∧ w≤1)(hu:‖u‖≤A)(hv:‖v‖≤A):
    ‖v+(w:ℂ)*(u-v)‖≤A:=by
  rw[show v+(w:ℂ)*(u-v)=(w:ℂ)*u+((1-w:ℝ):ℂ)*v by push_cast;ring]
  apply (norm_add_le ..).trans
  simp only[norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hw.1,abs_of_nonneg (sub_nonneg.mpr hw.2)]
  linarith only[mul_le_mul_of_nonneg_left hu hw.1,mul_le_mul_of_nonneg_left hv (sub_nonneg.mpr hw.2)]
def multiplier (j:ℕ)(i:Fin j)(A d:ℝ):ℝ:=(j.choose (i.val+1):ℝ)*(2*A*d^(j-(i.val+1)))
def plusTerm (f:Jets)(j:ℕ)(i:ℕ)(x:ℝ):ℂ:=(j.choose (i+1):ℂ)*(wJ (i+1) x*diffJ f (j-(i+1)) x)
lemma split_middle (f:Jets)(j:ℕ)(x:ℝ): middleJ f j x=
  (shiftJ f j x+wJ 0 x*diffJ f j x)+∑i:Fin j,plusTerm f j i x:=by
  unfold middleJ prodJet;rw[sum_range_succ',Fin.sum_univ_eq_sum_range (fun i=>plusTerm f j i x)];unfold plusTerm;simp;ring
lemma estimate_middle {f:Jets}{A d:ℝ}(ap:0≤A)(dp:0≤d)(j:ℕ){x:ℝ}(hx:x∈Icc (-(1/20):ℝ) (1/20))
   (a:∀k,‖f k x‖≤A*d^k)(b:∀k,‖shiftJ f k x‖≤A*d^k):
   ‖middleJ f j x‖≤A*d^j + ∑i:Fin j,multiplier j i A d*‖wJ (i.val+1) x‖:=by
  rw[split_middle];apply (norm_add_le ..).trans;apply add_le_add
  · exact blend_norm (w_range hx) (a j) (b j)
  · apply (norm_sum_le ..).trans;apply sum_le_sum;intro i _
    let k:=j-(i.val+1)
    have di:‖diffJ f k x‖≤2*A*d^k:=by
      apply (norm_sub_le ..).trans;linarith only[a k,b k]
    unfold plusTerm multiplier;rw[norm_mul,norm_mul,Complex.norm_natCast]
    convert mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left di (norm_nonneg (wJ (i.val+1) x))) (Nat.cast_nonneg (α:=ℝ) (j.choose (i.val+1))) using 1 <;>dsimp[k] <;>ring
lemma cont_jet {f:Jets}(h:chain f)(j:ℕ):Continuous (f j):=Differentiable.continuous (fun x=>(h j x).differentiableAt)
lemma integral_bound_const {a b A:ℝ}(ab:a≤b){f:ℝ→ℂ}(fc:Continuous f)(h:∀x∈Icc a b,‖f x‖≤A):
  (∫x in a..b,‖f x‖)≤(b-a)*A:=by
  have u:=intervalIntegral.integral_mono_on (μ:=volume) ab (fc.norm.intervalIntegrable ..) (continuous_const.intervalIntegrable ..) h
  simpa[intervalIntegral.integral_const,smul_eq_mul] using u
lemma bound_all_jet {s:Bool}{n:ℕ}{a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)){x:ℝ}(aL:-(1/20)≤x)(aR:x≤1+1/20)(j:ℕ):
    ‖atJet s n a j x‖≤4*(114/100:ℝ)^n*((n:ℝ)+1)^j:=by
  exact true_base_bound s n j a0 a1 dd (abs_le.mpr ⟨by linarith,by linarith⟩) (abs_le.mpr ⟨by linarith,by linarith⟩)
lemma integral_middle {f:Jets}(hf:chain f){A d:ℝ}(pa:0≤A)(pd:0≤d)
  (h:∀x∈Icc (-(1/20):ℝ) (1/20),∀k,‖f k x‖≤A*d^k ∧ ‖shiftJ f k x‖≤A*d^k):
    (∫x in (-(1/20):ℝ)..1/20,‖middleJ f 12 x‖) ≤
    1/10*(A*d^12)+∑i:Fin 12,multiplier 12 i A d*(Beta.gammaUpper i:ℝ):=by
  let terms:=fun (i:Fin 12) (x:ℝ)=>multiplier 12 i A d*‖wJ (i.val+1) x‖
  have ct(i:Fin 12):Continuous (terms i):=continuous_const.mul (cont_jet w_chain (i.val+1)).norm
  have cS:Continuous (fun x=>∑i:Fin 12,terms i x):=continuous_finset_sum _ (fun i _=>ct i)
  have pt:∀x∈Icc (-(1/20):ℝ) (1/20),‖middleJ f 12 x‖≤ A*d^12+∑i:Fin 12,terms i x:=
    fun x hx=>estimate_middle pa pd 12 hx (fun k=>(h x hx k).1) (fun k=>(h x hx k).2)
  have maj:=intervalIntegral.integral_mono_on (μ:=volume) (by norm_num : (-(1/20):ℝ)≤1/20)
    ((cont_jet (middle_chain hf) 12).norm.intervalIntegrable ..) ((continuous_const.add cS).intervalIntegrable ..) pt
  rw[intervalIntegral.integral_add (continuous_const.intervalIntegrable ..) (cS.intervalIntegrable ..),intervalIntegral.integral_const,
    intervalIntegral.integral_finset_sum (fun i _=>(ct i).intervalIntegrable ..)] at maj
  simp only[smul_eq_mul,show (1/20:ℝ)-(-(1/20))=1/10 by norm_num] at maj
  apply maj.trans;apply add_le_add_left;apply sum_le_sum;intro i _
  unfold terms;rw[intervalIntegral.integral_const_mul]
  apply mul_le_mul_of_nonneg_left (wL1 i);unfold multiplier;positivity
lemma geom_norm (s:Bool)(n:ℕ){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)):
   totalL1 (pieces (atJet s n a) 12)≤ (Beta.ampli (n+1):ℝ)*(Beta.shapePoly (n+1):ℝ):=by
  let f:=atJet s n a
  let A:=4*(114/100:ℝ)^n
  let d:ℝ:=n+1
  have left:=integral_bound_const (A:=A*d^12) (a:= -(1/2)) (b:= -(1/20)) (by norm_num) (cont_jet (shift_chain (at_chain s n a)) 12)
     (fun x hx=>bound_all_jet a0 a1 dd (by linarith[hx.1] : -(1/20)≤x+1) (by linarith[hx.2]) 12)
  have right:=integral_bound_const (A:=A*d^12) (a:=1/20) (b:=1/2) (by norm_num) (cont_jet (at_chain s n a) 12)
     (fun x hx=>bound_all_jet a0 a1 dd (by linarith[hx.1]) (by linarith[hx.2]) 12)
  have mid:=integral_middle (f:=f) (at_chain s n a) (A:=A) (d:=d) (by unfold A;positivity) (by unfold d;positivity)
    (fun x hx k=>⟨bound_all_jet a0 a1 dd hx.1 (by linarith[hx.2]) k,
       bound_all_jet a0 a1 dd (by linarith[hx.1] : -(1/20)≤x+1) (by linarith[hx.2]) k⟩)
  have B:(Beta.ampli (n+1):ℝ)=A:=by unfold Beta.ampli A;push_cast;norm_num
  have Q:(Beta.shapePoly (n+1):ℝ)=d^12+2*∑i:Fin 12,((12:ℕ).choose (i.val+1):ℝ)*(Beta.gammaUpper i:ℝ)*d^(11-i.val):=by unfold Beta.shapePoly d;push_cast;ring
  have sumid:(∑i:Fin 12,multiplier 12 i A d*(Beta.gammaUpper i:ℝ))=
      A*2*∑i:Fin 12,((12:ℕ).choose (i.val+1):ℝ)*(Beta.gammaUpper i:ℝ)*d^(11-i.val):=by
      rw[mul_sum];apply sum_congr rfl;intro i _;unfold multiplier;rw[show 12-(i.val+1)=11-i.val by omega];ring
  rw[B,Q];change (∫x in (-(1/2):ℝ)..(-(1/20)),‖shiftJ f 12 x‖)+(∫x in (-(1/20):ℝ)..1/20,‖middleJ f 12 x‖)+
    (∫x in (1/20:ℝ)..1/2,‖f 12 x‖)≤_
  rw[sumid] at mid;linarith only[left,mid,right]
end
end SphericalDesigns.Construction.Latitude.Kernel

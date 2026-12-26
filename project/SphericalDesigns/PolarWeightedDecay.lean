import SphericalDesigns.LatitudeGeneralSymbol
import SphericalDesigns.LatitudeManuscriptSign
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 2000000
def weightedMul (A:ℕ→ℝ)(i:Fin 12):ℝ:=((12:ℕ).choose (i.val+1):ℝ)*(2*A (11-i.val))
def weightedShape(A:ℕ→ℝ):ℝ:=A 12+∑i:Fin 12,weightedMul A i*(Beta.gammaUpper i:ℝ)
theorem weights_l1 {f:Jets}(hf:chain f)(A:ℕ→ℝ)(pos:∀j,0≤A j)
 (ans:∀ {x:ℝ}, -(1/20)≤x → x≤1+1/20 → ∀j≤12,‖f j x‖≤A j):
 totalL1 (pieces f 12)≤weightedShape A:=by
 let terms:Fin 12→ℝ→ℝ:=fun i x=>weightedMul A i*‖wJ (i.val+1) x‖
 have ct(i:Fin 12):Continuous (terms i):=continuous_const.mul (cont_jet w_chain (i.val+1)).norm
 have cS:Continuous (fun x=>∑i:Fin 12,terms i x):=continuous_finset_sum _ (fun i _=>ct i)
 have nz(i:Fin 12):0≤weightedMul A i:=mul_nonneg (Nat.cast_nonneg _) (mul_nonneg (by norm_num) (pos _))
 have z:∀x∈Icc (-(1/20):ℝ) (1/20),‖middleJ f 12 x‖≤A 12+∑i:Fin 12,terms i x:=by
   intro x hx
   have p(j)(hj:j≤12):‖f j x‖≤A j:=ans hx.1 (by linarith[hx.2]) j hj
   have q(j)(hj:j≤12):‖shiftJ f j x‖≤A j:=ans (by linarith[hx.1]:-(1/20)≤x+1) (by linarith[hx.2]) j hj
   rw[split_middle];apply (norm_add_le ..).trans;apply add_le_add
   · exact blend_norm (w_range hx) (p 12 le_rfl) (q 12 le_rfl)
   · apply (norm_sum_le ..).trans;apply sum_le_sum;intro i _
     have k:12-(i.val+1)=11-i.val:=by omega
     have di:‖diffJ f (11-i.val) x‖≤2*A (11-i.val):=by
       apply (norm_sub_le ..).trans;linarith only[p (11-i.val) (by omega),q (11-i.val) (by omega)]
     unfold plusTerm terms weightedMul;rw[k,norm_mul,norm_mul,Complex.norm_natCast]
     have v:=mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left di (norm_nonneg (wJ (i.val+1) x))) (Nat.cast_nonneg (α:=ℝ) ((12:ℕ).choose (i.val+1)))
     convert v using 1 <;>ring
 have maj:=intervalIntegral.integral_mono_on (μ:=volume) (by norm_num:(-(1/20):ℝ)≤1/20)
   ((cont_jet (middle_chain hf) 12).norm.intervalIntegrable ..) ((continuous_const.add cS).intervalIntegrable ..) z
 rw[intervalIntegral.integral_add (continuous_const.intervalIntegrable ..) (cS.intervalIntegrable ..),
  intervalIntegral.integral_const,intervalIntegral.integral_finset_sum (fun i _=>(ct i).intervalIntegrable ..)] at maj
 simp only[smul_eq_mul,show (1/20:ℝ)-(-(1/20))=1/10 by norm_num] at maj
 have isum:(∑i:Fin 12,∫x in (-(1/20):ℝ)..1/20,terms i x)≤∑i:Fin 12,weightedMul A i*(Beta.gammaUpper i:ℝ):=by
   apply sum_le_sum;intro i _;unfold terms;rw[intervalIntegral.integral_const_mul]
   exact mul_le_mul_of_nonneg_left (wL1 i) (nz i)
 have left:=integral_bound_const (A:=A 12) (a:= -(1/2)) (b:= -(1/20)) (by norm_num) (cont_jet (shift_chain hf) 12)
   (fun x hx=>ans (by linarith[hx.1]: -(1/20)≤x+1) (by linarith[hx.2]) 12 le_rfl)
 have right:=integral_bound_const (A:=A 12) (a:=1/20) (b:=1/2) (by norm_num) (cont_jet hf 12)
   (fun x hx=>ans (by linarith[hx.1]: -(1/20)≤x) (by linarith[hx.2]) 12 le_rfl)
 unfold weightedShape;change (∫x in (-(1/2):ℝ)..(-(1/20)),‖shiftJ f 12 x‖)+(∫x in (-(1/20):ℝ)..1/20,‖middleJ f 12 x‖)+(∫x in (1/20:ℝ)..1/2,‖f 12 x‖)≤_
 linarith only[left,right,maj,isum]
theorem weighted_decay {f:Jets}(hf:chain f)(A:ℕ→ℝ)(pos:∀j,0≤A j)
 (ans:∀ {x:ℝ}, -(1/20)≤x → x≤1+1/20 → ∀j≤12,‖f j x‖≤A j){l:ℤ}(nz:l≠0):
 ‖Operator.physCoeff (f 0) l‖≤weightedShape A/(2*Real.pi*|(l:ℝ)|)^12:=by
 unfold Operator.physCoeff
 rw[Operator.glued_coeff hf (-l)]
 have h:=full_bound 12 (neg_ne_zero.mpr nz) (pieces f) (fun j _ i=>cont_jet (pieces_chain hf i) j) (fun j _ i x _=>pieces_chain hf i j x) (fun j hj=>pieces_period f j hj)
 simp only[Int.cast_neg,abs_neg] at h
 exact h.trans (div_le_div_of_nonneg_right (weights_l1 hf A pos ans) (by positivity))
#print axioms weighted_decay
end
end SphericalDesigns.Construction.Latitude.Kernel

import SphericalDesigns.Interval.WholeRow328
import SphericalDesigns.ExactC313.Feature

open SphereCert.Support SphereCert.Support.Seed313 SphereCert.Support.Seed313.Endpoint
open scoped BigOperators
namespace SphericalDesigns.ExactC313
open Polar Row328
noncomputable section
private lemma sqDif (j:ℕ) : (294+j)^2-293^2=(j+1)*(587+j) := by
  apply Nat.sub_eq_of_eq_add;ring
private lemma denomDif (j:ℕ) : 4*(294+j)^2-1=(587+2*j)*(589+2*j) := by
  apply Nat.sub_eq_of_eq_add;ring

lemma aSlot_true (j:ℕ) : (α j).value = 1/waveOff 293 j := by
  unfold α SqrtSlot.value waveOff
  simp only [sqDif,denomDif,Nat.cast_mul,Nat.cast_add,Nat.cast_ofNat,Nat.cast_one]
  rw[one_div,←Real.sqrt_inv]
  congr 1
  rw[inv_div]
  ring

lemma bSlot_true (j:ℕ) : (β (j+1)).value = waveOff 293 j/waveOff 293 (j+1) := by
  dsimp only [β,SqrtSlot.value,waveOff]
  rw [show 294+(j+1)-1=294+j by omega]
  simp only [sqDif,denomDif,Nat.cast_mul,Nat.cast_add,Nat.cast_ofNat,Nat.cast_one]
  rw[←Real.sqrt_div (by positivity)]
  congr 1
  field_simp
  ring

lemma factor_true (j:ℕ) : (factor j).value*eigInv 293 0=eigInv 293 j :=by
  unfold factor SqrtSlot.value eigInv
  rw[Real.sqrt_div (by positivity)]
  push_cast
  norm_num only [Nat.cast_ofNat,Nat.cast_zero,add_zero]
  have a : Real.sqrt (293*294:ℝ)≠0:=by positivity
  have b : Real.sqrt ((293+(j:ℝ))*(293+j+1))≠0:=by positivity
  norm_num only [show (293+1:ℝ)=294 by norm_num]
  field_simp

lemma trueRealPair (s x:ℝ) (k:ℕ):
  (realPair (fun j=>(α j).value) (fun j=>(β j).value) x
      (actualWave 293 0 s x) k).2=actualWave 293 k s x :=by
  induction k using Nat.twoStepInduction with
  | zero=>rfl
  | one=>simp [realPair,actual_seed_next,aSlot_true];ring
  | more j h₀ h₁=>
    change (α (j+1)).value*x*(realPair _ _ _ _ (j+1)).2 -
      (β (j+1)).value*(realPair _ _ _ _ j).2=_
    rw[h₁,h₀,aSlot_true,bSlot_true,divided_jacobi 293 j]

private def hscale (a:ℕ):ℝ:=Real.sqrt (3159/9859600:ℝ)*293*eigInv 293 0/Real.sin (θ a)

lemma seed_true {a:ℕ} (h:Real.sin (θ a)≠0) :
   coeff*Real.sin (θ a)^292=hscale a*actualWave 293 0 (Real.sin (θ a)) (Real.cos (θ a)) := by
  rw[actual_seed_diagonal,trueNormProduct]
  unfold hscale coeff eigInv
  change _ = _ * (diagP 293 * Real.sin (θ a)^(292+1))
  rw[pow_succ]
  norm_num only [Nat.cast_ofNat,Nat.cast_zero,add_zero,show (293+1:ℝ)=294 by norm_num]
  field_simp <;> ring

lemma analytic_true {a:ℕ} (h:Real.sin (θ a)≠0) (k:ℕ) :
  (factor k).value*analytic a k = Real.sqrt (3159/9859600:ℝ)*eastCol 293 k (θ a) := by
  unfold analytic
  rw[seed_true h,(realPair_scaled ..).2,trueRealPair]
  unfold eastCol radialCol hscale
  linear_combination (Real.sqrt (3159/9859600:ℝ)*293/Real.sin (θ a)*
      actualWave 293 k (Real.sin (θ a)) (Real.cos (θ a)))*factor_true k

theorem trueRow328 (i:Fin 21) :
  |1099511627776*(Real.sqrt (3159/9859600:ℝ)*(eastCol 293 i (θ a₁)+eastCol 293 i (θ a₂)))-Ar 328 i|≤1:=by
  have nz (a:ℕ) (ha:0<a) (h:50*a<157*D):Real.sin (θ a)≠0:=by
    have ht:=dyadic_angles ha (by decide:0<D) h
    exact (Real.sin_pos_of_pos_of_lt_pi ht.1 ht.2.2).ne'
  have h:=Row328.verified i
  rw[analyticRow,mul_add,analytic_true (nz _ (by decide:0<a₁) (by decide)),
    analytic_true (nz _ (by decide:0<a₂) (by decide)),←mul_add] at h
  have hc:Ai 328 i=centers.getD i 0 :=by fin_cases i <;> decide
  rw[Ar,hc]
  unfold S at h
  norm_num only [Nat.reducePow,Nat.cast_ofNat,Int.cast_ofNat] at h ⊢
  rw[abs_le];rcases abs_lt.mp h with ⟨hl,hu⟩
  constructor <;> linarith

#print axioms trueRow328
end
end SphericalDesigns.ExactC313

import SphericalDesigns.WindTail.AllSigned
import SphericalDesigns.UniformProduct
import SphericalDesigns.MeasuredColumns

/-! Reindexing the full non-zonal real test space by Fourier order. A test
giving Re(α exp(imφ)) in the real basis has coefficient α/√2 at one
sign of m in the normalized complex basis. -/
namespace SphericalDesigns.Construction.Orders
open Finset SphericalDesigns.Mask.Tail SphericalDesigns.Polar Staggered
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 750000

abbrev Slot (t : ℕ) := Σ d : Fin t, Fin (d.val+1)
def width {t : ℕ} (m : Fin t) := t-1-m.val
abbrev ByOrder (t : ℕ) := Σ m : Fin t, Fin (width m+1)

variable {t : ℕ}
def degree (m : Fin t) (k : Fin (width m+1)) : Slot t :=
  ⟨⟨m.val+k.val,by have h := k.isLt; unfold width at h; omega⟩,⟨m.val,by dsimp; omega⟩⟩

def bySlot (t : ℕ) : ByOrder t ≃ Slot t where
  toFun s := degree s.1 s.2
  invFun s := ⟨⟨s.2.val,by omega⟩,⟨s.1.val-s.2.val,by dsimp [width]; omega⟩⟩
  left_inv := by
    rintro ⟨⟨m,hm⟩,⟨k,hk⟩⟩
    simp [degree]
  right_inv := by
    intro s
    have e : s.2.val + (s.1.val - s.2.val) = s.1.val := by omega
    apply Sigma.ext (Fin.ext e)
    exact (Fin.heq_ext_iff (congrArg Nat.succ e)).mpr rfl

def test (y : OscRows t) (s : Slot t) : ℂ :=
  ⟨y ⟨s.1,s.2,false⟩,y ⟨s.1,s.2,true⟩⟩

def coeff (y : OscRows t) (m : Fin t) (k : Fin (width m+1)) : ℂ :=
  conj (test y (degree m k)) * (Real.sqrt 2 : ℂ) / 2

def part (y : OscRows t) (m : Fin t) : ℝ :=
  nativeEnergy m.val (width m) (coeff y m)

lemma test_norm (y : OscRows t) : ‖y‖^2 = ∑ s, ‖test y s‖^2 := by
  rw [EuclideanSpace.norm_sq_eq,Fintype.sum_sigma,Fintype.sum_sigma]
  apply sum_congr rfl
  intro d _
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro m _
  simp only [Fintype.sum_bool,Real.norm_eq_abs,sq_abs,Complex.sq_norm,Complex.normSq_apply,test]
  ring

lemma coeff_norm (y : OscRows t) (m : Fin t) (k : Fin (width m+1)) :
    2 * Complex.normSq (coeff y m k) = ‖test y (degree m k)‖^2 := by
  rw [← Complex.sq_norm,coeff,norm_div,norm_mul,RCLike.norm_conj,Complex.norm_real,
    Real.norm_eq_abs,abs_of_nonneg (Real.sqrt_nonneg _),div_pow,mul_pow,Real.sq_sqrt (by norm_num)]
  norm_num
  ring

lemma part_formula (y : OscRows t) (m : Fin t) :
    part y m = ∑ k, ‖test y (degree m k)‖^2 := by
  rw [part,nativeEnergy,mixed_orthogonality,mul_sum]
  exact sum_congr rfl fun _ _ => coeff_norm .. 

theorem parts (y : OscRows t) : ∑ m, part y m = ‖y‖^2 := by
  rw [test_norm,← Equiv.sum_comp (bySlot t),Fintype.sum_sigma]
  exact sum_congr rfl fun _ _ => part_formula ..

lemma part_nonneg (y : OscRows t) (m : Fin t) : 0 ≤ part y m := enPos ..

def north (L : ℕ) (y : OscRows t) (a : ℝ) (m : Fin t) : ℂ :=
  nativeV (m:=m.val) L (a/L) (coeff y m)

def east (L : ℕ) (y : OscRows t) (a : ℝ) (m : Fin t) : ℂ :=
  Complex.I * nativeH (m:=m.val) L (a/L) (coeff y m)

def amp (L : ℕ) (y : OscRows t) (a : ℝ) (v : Bool) (m : Fin t) : ℂ :=
  if v then north L y a m else east L y a m

def realColumn (L : ℕ) (y : OscRows t) (θ σ : ℝ) (v : Bool) (s : Slot t) : ℂ :=
  let m := s.2.val + 1
  let k := s.1.val + 1 - m
  conj (test y s) *
    (if v then ((σ/L * realModeNorm m * northCol m k θ : ℝ) : ℂ)
     else ((1/L * realModeNorm m * eastCol m k θ : ℝ) : ℂ)*Complex.I)

def unit (σ : ℝ) (v : Bool) : ℂ := if v then (σ:ℂ) else 1

lemma column_sum (L : ℕ) (y : OscRows t) (θ σ : ℝ) (v : Bool) (m : Fin t)
    (lp : 0 < L) :
    (∑ k, realColumn L y θ σ v (degree m k)) =
      2 * unit σ v * amp L y (L*θ) v m := by
  have p : (L:ℝ) ≠ 0 := by exact_mod_cast lp.ne'
  simp only [amp,north,east,nativeV,nativeH,weightedWave,mul_div_cancel_left₀ _ p,
    Complex.real_smul,mul_sum]
  cases v <;> simp only [Bool.false_eq_true,if_true,if_false,mul_sum] <;>
    apply sum_congr rfl <;> intro k _
  all_goals
    simp only [realColumn,degree,realModeNorm,Nat.succ_ne_zero,if_false,if_true,
      Bool.false_eq_true,unit,coeff,show m.val + k.val + 1 - (m.val + 1) = k.val by omega]
    push_cast
    ring

theorem real_sample (L : ℕ) (y : OscRows t) (θ σ : ℝ) (v : Bool) (s : ℝ) {N : ℕ}
    (u : Fin N) (lp : 0 < L) :
    ringEval (fun j : Slot t => j.2.val+1) (realColumn L y θ σ v) s u =
      2 * ringEval order (fun m => unit σ v * amp L y (L*θ) v m) s u := by
  unfold ringEval
  have two (z : ℂ) : 2*z.re = ((2:ℂ)*z).re := by simp
  rw [← Equiv.sum_comp (bySlot t),Fintype.sum_sigma,two]
  apply congrArg Complex.re
  rw [mul_sum]
  apply sum_congr rfl
  intro m _
  change (∑ k, realColumn L y θ σ v (degree m k) * phase (order m) _) = _
  rw [← sum_mul,column_sum L y θ σ v m lp]
  push_cast
  ring

end
end SphericalDesigns.Construction.Orders

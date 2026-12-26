import SphericalDesigns.Dense.TrigIntegrals

/-! Product identities for the two parity classes. -/
namespace SphericalDesigns.Dense
open Finset Real MeasureTheory
open scoped Interval
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def smallIndex (u i : ℕ) := normIndex (i+(512-u))
def bigIndex (p u i : ℕ) := normIndex (i+(512+u+p))
def waveD (p : ℕ) (θ : ℝ) (j : ℕ) := freq p j * waveV p θ j
def vp (p u i : ℕ) (θ : ℝ) :=
  freq p u * freq p i *
    comb (decide (p≠0)) (Cfun (smallIndex u i) θ) (Cfun (bigIndex p u i) θ)
def hp (p u i : ℕ) (θ : ℝ) :=
  comb (decide (p=0)) (Rfun (smallIndex u i) θ) (Rfun (bigIndex p u i) θ)
def vInt (p u i : ℕ) := ∫ θ in (0:ℝ)..π, vp p u i θ
def hInt (p u i : ℕ) := ∫ θ in (0:ℝ)..π, hp p u i θ

lemma vp_cont (p u i : ℕ) : Continuous (vp p u i) := by
  unfold vp comb
  apply continuous_const.mul
  split_ifs
  · exact (Ccont _).add (Ccont _)
  · exact (Ccont _).sub (Ccont _)

lemma hp_cont (p u i : ℕ) : Continuous (hp p u i) := by
  unfold hp comb;split_ifs
  · exact (Rcont _).add (Rcont _)
  · exact (Rcont _).sub (Rcont _)

lemma comb_integral (s : Bool) {f g : ℝ → ℝ} (u : Continuous f) (v : Continuous g) :
    (∫ θ in (0:ℝ)..π, comb s (f θ) (g θ)) =
    comb s (∫ θ in (0:ℝ)..π, f θ) (∫ θ in (0:ℝ)..π, g θ) := by
  unfold comb;split_ifs
  · exact intervalIntegral.integral_add (u.intervalIntegrable ..) (v.intervalIntegrable ..)
  · exact intervalIntegral.integral_sub (u.intervalIntegrable ..) (v.intervalIntegrable ..)

lemma vInt_eq (p u i : ℕ) : vInt p u i =
    freq p u * freq p i *
      comb (decide (p≠0)) (Cint (smallIndex u i)) (Cint (bigIndex p u i)) := by
  unfold vInt vp
  rw [intervalIntegral.integral_const_mul,comb_integral _ (Ccont _) (Ccont _)];rfl

lemma hInt_eq (p u i : ℕ) : hInt p u i =
    comb (decide (p=0)) (Rint (smallIndex u i)) (Rint (bigIndex p u i)) :=
  comb_integral _ (Rcont _) (Rcont _)

variable {u i p : ℕ}

lemma low_cos (a : u < 512) (p i : ℕ) (θ : ℝ) :
    cos (2*(smallIndex u i:ℝ)*θ) = cos (freq p u*θ-freq p i*θ) := by
  unfold smallIndex normIndex freq
  rcases le_total i u with h|h
  · rw [show (i+(512-u)-512)+(512-(i+(512-u))) = u-i by omega,Nat.cast_sub h]
    congr 1;ring
  · rw [show (i+(512-u)-512)+(512-(i+(512-u))) = i-u by omega,Nat.cast_sub h,←cos_neg]
    congr 1;ring

lemma high_cos (p u i : ℕ) (θ : ℝ) :
    cos (2*(bigIndex p u i:ℝ)*θ) = cos (freq p u*θ+freq p i*θ) := by
  unfold bigIndex normIndex freq
  rw [show i+(512+u+p)-512+(512-(i+(512+u+p))) = i+u+p by omega]
  push_cast;congr 1;ring

lemma vp_eval (a : u < 512) (p i : ℕ) (θ : ℝ) :
    vp p u i θ = (sin θ/2)*(waveD p θ u * waveD p θ i) := by
  simp only [vp,Cfun,low_cos a p,high_cos,cos_sub,cos_add,waveD,waveV,comb,
    decide_eq_true_eq]
  by_cases e : p=0 <;> simp only [e,ne_eq,not_true_eq_false,not_false_eq_true,
    if_true,if_false] <;> ring

lemma hp_eval (a : u < 512) (p i : ℕ) (θ : ℝ) :
    2*sin θ*hp p u i θ =
      waveF p θ u * waveF p θ i - (if p=0 then 1 else 0) := by
  have t := Rfun_mul (smallIndex u i) θ
  have v := Rfun_mul (bigIndex p u i) θ
  rw [low_cos a p,cos_sub] at t
  rw [high_cos,cos_add] at v
  simp only [hp,comb,decide_eq_true_eq,waveF]
  split_ifs <;> linarith only [t,v]

lemma vInt_error (a : u < 512) (b : i < 512) (c : p ≤ 1) :
    |(vert p u i:ℝ)/2^164-vInt p u i| ≤ 1/10^40 := by
  have step (s : Bool) := comb_diff s (Cint_error (i+(512-u)) (by omega))
    (Cint_error (i+(512+u+p)) (by omega))
  have r := mul_bound (mul_bound (freq_small c (le_refl 512) a)
    (freq_small c (le_refl 512) b)) (step (decide (p≠0)))
  rw [vInt_eq]
  refine le_trans (le_of_eq ?_) (r.trans (by norm_num))
  congr 1
  simp only [vert,smallIndex,bigIndex,comb,freq,decide_eq_true_eq]
  by_cases e : p=0 <;> simp only [e,ne_eq,not_true_eq_false,not_false_eq_true,if_true,if_false]
  all_goals push_cast;ring

lemma hInt_error (a : u < 512) (b : i < 512) (c : p ≤ 1) :
    |(horiz p u i:ℝ)/2^164-hInt p u i| ≤ 1/10^44 := by
  have r := comb_diff (decide (p=0)) (Rint_error (i+(512-u)) (by omega))
    (Rint_error (i+(512+u+p)) (by omega))
  rw [hInt_eq]
  refine le_trans (le_of_eq ?_) (r.trans (by norm_num))
  congr 1
  simp only [horiz,smallIndex,bigIndex,comb,decide_eq_true_eq]
  split_ifs <;> push_cast <;> ring

end
end SphericalDesigns.Dense

import SphericalDesigns.Projector.Envelope

namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536

structure State where
  x : ℕ → ℕ → ℝ
  b : Bool → ℕ → ℝ
  t : ℝ
  h : ℝ

structure Valid (l r : ℝ) (W : Limits) (S : State) : Prop where
  src : ∃ a b, |a| ≤ r ∧ |b| ≤ r ∧
    ∀ k < 18, On l r (W.source k) (subtract a b W S.x k)
  direct : ∀ s, On l r (W.body s) (S.b s)
  target : Near l r W.target W.span S.t
  pulse : |S.h| ≤ r*860

def prediction (T : Bank) (g : Goal) (q : Row) (S : State) :=
  total T g q S.x + 10^11*(hdot (vec q g true) (S.b true) +
    hdot (vec q g false) (S.b false) - q.t*S.t) + (pulseTerm q g T:ℝ)*S.h

variable {l r : ℝ} {q : Row} {g : Goal} {T : Bank} {W : Limits} {S : State}

lemma cost_sources (a : Valid l r W S) (h : Safe q) :
    Near l r (physical T W g q).1 ((physical T W g q).2+fee T W g q)
      (total T g q S.x) := by
  obtain ⟨u,v,hu,hv,hx⟩ := a.src
  have p := all_on (T:=T) (g:=g) h hx
  have z := deduct (T:=T) (g:=g) (W:=W) h S.x hu hv
  unfold Near at p ⊢
  rw [Int.cast_add,mul_add r]
  convert (abs_add_le ..).trans (add_le_add p z) using 1
  congr 1;ring

lemma cost_target (a : Valid l r W S) (q : Row) :
    Near l r (-(q.t*W.target)) (|q.t| *W.span) (-(q.t*S.t)) := by
  have z := a.target
  unfold Near at z ⊢
  rw [Int.cast_neg,Int.cast_mul,Int.cast_mul,Int.cast_abs,
    show 10^9*(-((q.t:ℝ)*S.t))-l*(-((q.t:ℝ)*W.target)) =
      -(q.t:ℝ)*(10^9*S.t-l*W.target) by ring,abs_mul,abs_neg]
  exact (mul_le_mul_of_nonneg_left z (abs_nonneg _)).trans_eq (by ring)

lemma cost_pulse (a : Valid l r W S) (T : Bank) (q : Row) (g : Goal) :
    Near l r 0 (|pulseTerm q g T| *(860*10^9)) ((pulseTerm q g T:ℝ)*S.h) := by
  rw [Near,Int.cast_zero,mul_zero,sub_zero,Int.cast_mul,Int.cast_abs,abs_mul,abs_mul,
    abs_of_pos (by norm_num : 0 < (10:ℝ)^9)]
  push_cast
  exact (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left a.pulse (abs_nonneg _))
    (by positivity : (0:ℝ) ≤ 10^9)).trans_eq (by ring)

lemma cost_scale {c d : ℤ} {x : ℝ} (a : Near l r c d x) :
    Near l r (10^11*c) (10^11*d) (10^11*x) := by
  unfold Near at a ⊢
  simp only [Int.cast_mul, Int.cast_pow,Int.cast_ofNat]
  rw [show 10^9*(10^11*x)-l*(10^11*c)=10^11*(10^9*x-l*c) by ring,
    abs_mul,abs_of_pos (by norm_num : 0 < (10:ℝ)^11)]
  exact (mul_le_mul_of_nonneg_left a (by norm_num : (0:ℝ) ≤ 10^11)).trans_eq (by ring)

theorem pricing (a : Valid l r W S) (h : Safe q) :
    Near l r (cost T W g q).1 (cost T W g q).2 (prediction T g q S) := by
  have t := (body_on (g:=g) h (a.direct true)).add (body_on (g:=g) h (a.direct false))
  have z := ((cost_sources (T:=T) (g:=g) a h).add
    (cost_scale (t.add (cost_target a q)))).add (cost_pulse a T q g)
  simp only [cost,prediction]
  simp only [fee,add_zero,←sub_eq_add_neg] at z
  convert z using 1
  ring

end
end SphericalDesigns.Construction.Projector

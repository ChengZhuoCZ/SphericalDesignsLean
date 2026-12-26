import SphericalDesigns.Aliases.Rates
import SphericalDesigns.Box954.SourceFourier
import SphericalDesigns.TriangularRows

/-! The remaining frequencies on a ring. At the first six levels
only the first multiple has been removed. For the others the
whole ring is bounded, including the first multiple. -/
namespace SphericalDesigns.Construction.Aliases
open Finset Real SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (sparseSource packRates norm_pack anchorAngle)
noncomputable section
set_option maxHeartbeats 1900000

def retained (d q m : ℕ) := d < 6 ∧ m = q
instance (d q m : ℕ) : Decidable (retained d q m) := by unfold retained;infer_instance

def tail (d q : ℕ) (θ φ : ℝ) (m l : ℕ) :=
  if retained d q m then 0 else sparseSource q m (l-m) θ φ
def residual (t d q : ℕ) (θ φ : ℝ) := packRates t (tail d q θ φ)
def live (L d q : ℕ) := (Ico 1 L).filter fun m => q ∣ m ∧ ¬retained d q m
def cone (L d q : ℕ) (θ : ℝ) := slope d*L*|sin θ| ≤ (start d q:ℝ)

variable {t L d q m : ℕ} {θ : ℝ}

lemma live_spec (a : m ∈ live L d q) : start d q ≤ m ∧ m < L ∧
    (m = start d q ∨ start d q+q ≤ m) := by
  simp only [live,mem_filter,mem_Ico,retained] at a
  obtain ⟨⟨p,h⟩,⟨k,rfl⟩,v⟩ := a
  have k1 : 1 ≤ k := Nat.pos_of_ne_zero (by intro w;rw [w,mul_zero] at p;omega)
  by_cases l : d < 6
  · rw [start,if_pos l]
    have k2 : 2 ≤ k := by
      have : k ≠ 1 := fun w => v ⟨l,by rw [w,mul_one]⟩
      omega
    refine ⟨by nlinarith only [Nat.mul_le_mul_left q k2],h,?_⟩
    rcases k2.eq_or_lt with f|f
    · left;rw [←f,mul_comm]
    · right; nlinarith only [Nat.mul_le_mul_left q (show 3 ≤ k by omega)]
  · rw [start,if_neg l]
    refine ⟨by simpa using Nat.mul_le_mul_left q k1,h,?_⟩
    rcases k1.eq_or_lt with f|f
    · left;rw [←f,mul_one]
    · right;nlinarith only [Nat.mul_le_mul_left q (show 2 ≤ k by omega)]

lemma live_sum (t d q : ℕ) (θ φ : ℝ) :
    ‖residual t d q θ φ‖^2 =
      ∑ m ∈ live (t+1) d q, ∑ l ∈ Ico m (t+1), ‖tail d q θ φ m l‖^2 := by
  rw [residual,norm_pack,live]
  symm
  apply sum_subset (filter_subset _ _)
  intro m hm no
  have v : ¬(q ∣ m ∧ ¬retained d q m) := fun p => no (mem_filter.mpr ⟨hm,p⟩)
  apply sum_eq_zero
  intro l _
  by_cases f : retained d q m
  · simp [tail,f]
  · have u : ¬ q ∣ m := fun e => v ⟨e,f⟩
    simp [tail,f,sparseSource,u]

lemma single (lp : 0 < L) (p : 13 ≤ q) (h : cone L d q θ) (φ : ℝ)
    (a : m ∈ live L d q) :
    ∑ l ∈ Ico m L, ‖tail d q θ φ m l‖^2 ≤ 4*q*(rate d^2)^m := by
  have u := (live_spec a).1
  have e := (min_start d q).trans u
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : m ≠ 0)
  have v := measured_lane_general L j lp θ (anchorAngle q φ)
    (slope_pos d) (radius_one d) (valid d) (sq_nonneg _) (exp_rate d)
    (h.trans (by exact_mod_cast u))
  obtain ⟨_,t,no⟩ := mem_filter.mp a
  have c : (q:ℝ) ≤ (j:ℝ)+1 := by exact_mod_cast e
  have k : (q:ℝ)^2 * (2*(2/((j:ℝ)+1))) ≤ 4*q := by
    field_simp
    nlinarith only [mul_le_mul_of_nonneg_left c (Nat.cast_nonneg q)]
  simp only [tail,if_neg no,sparseSource,if_neg (by omega : q ≠ 0),if_pos t,norm_mul,
    Complex.norm_natCast,mul_pow,← mul_sum]
  exact (mul_le_mul_of_nonneg_left v (sq_nonneg _)).trans (by
    rw [←mul_assoc 2,←mul_assoc]
    exact mul_le_mul_of_nonneg_right k (by positivity))

theorem bound (p : 13 ≤ q) (h : cone (t+1) d q θ) (φ : ℝ) :
    ‖residual t d q θ φ‖^2 ≤ 5*q*(rate d^2)^(start d q) := by
  rw [live_sum]
  have r := rate_bounds d
  have v := geometric (n:=t+1) p (sq_nonneg (rate d))
    (pow_le_pow_left₀ r.1 r.2 2) (live (t+1) d q) (fun _ a => live_spec a)
  refine (sum_le_sum (fun _ a => single (Nat.succ_pos t) p h φ a)).trans ?_
  rw [←mul_sum]
  exact (mul_le_mul_of_nonneg_left v (by positivity : (0:ℝ) ≤ 4*q)).trans_eq (by ring)

end
end SphericalDesigns.Construction.Aliases


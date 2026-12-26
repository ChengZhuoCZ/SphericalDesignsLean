import SphericalDesigns.Enclosure.Stability
import SphericalDesigns.Interval.TrigonometricEnclosure

/-! Certified sine and cosine seeds by argument reduction, integer
Taylor polynomials and exact floor division. -/
namespace SphericalDesigns.Construction.Enclosure
open Real Finset SphereCert.Support
set_option maxHeartbeats 1200000

def denomTrig (q n : ℕ) := (n.factorial : ℤ)*(q:ℤ)^n
def series (f : ℕ → ℤ) (p q : ℕ) : ℕ → ℤ
  | 0 => f 0
  | k+1 => ((k+1:ℕ):ℤ)*q*series f p q k + (p:ℤ)^(k+1)*f (k+1)

def H : ℤ := 10^116
def seed (f : ℕ → ℤ) (p q : ℕ) := series f p q 119 * H / denomTrig q 119
def sine0 (p q : ℕ) := seed (fun k => (trigSigns k).1) p q
def cosine0 (p q : ℕ) := seed (fun k => (trigSigns k).2) p q

noncomputable section
variable {p q : ℕ}

lemma denom_pos (v : 0 < q) (n : ℕ) : 0 < denomTrig q n := by
  unfold denomTrig
  have := Nat.factorial_pos n
  positivity

lemma series_correct (v : 0 < q) (p n : ℕ) (f : ℕ → ℤ) :
    (series f p q n:ℝ) = (denomTrig q n:ℝ)*polyReal f n ((p:ℝ)/q) := by
  have q0 : 0 < (q:ℝ) := by exact_mod_cast v
  induction n with
  | zero => simp [series,denomTrig,polyReal]
  | succ n ih =>
    rw [series]
    push_cast
    rw [ih]
    unfold denomTrig polyReal
    rw [sum_range_succ _ (n+1),Nat.factorial_succ]
    push_cast
    have h : (n.factorial:ℝ) ≠ 0 := by positivity
    rw [div_pow]
    field_simp
    ring

lemma H_pos : 0 < H := by decide +kernel
lemma HR : (H:ℝ) = 10^116 := by norm_num [H]

lemma floor_scaled (A : ℤ) {D : ℤ} (hd : 0 < D) :
    |((A/D:ℤ):ℝ) - (A:ℝ)/D| ≤ 1 := by
  have dl : (A/D)*D ≤ A := Int.ediv_mul_le A hd.ne'
  have dr : A < (A/D+1)*D := by
    have r := Int.emod_lt_of_pos A hd
    linarith only [Int.emod_add_mul_ediv A D,r]
  have l : ((A/D:ℤ):ℝ)*D ≤ (A:ℝ) := by exact_mod_cast dl
  have r : (A:ℝ) < (((A/D:ℤ):ℝ)+1)*D := by exact_mod_cast dr
  have t : (0:ℝ) < D := by exact_mod_cast hd
  have x := (le_div_iff₀ t).mpr l
  have y := (div_lt_iff₀ t).mpr r
  rw [abs_le];constructor <;> linarith only [x,y]

lemma seed_correct (v : 0 < q) (p : ℕ) (f : ℕ → ℤ) :
    |(seed f p q:ℝ)/(H:ℝ) - polyReal f 119 ((p:ℝ)/q)| ≤ 1/(H:ℝ) := by
  have r := floor_scaled (series f p q 119*H) (denom_pos v 119)
  have t : (0:ℝ) < H := by exact_mod_cast H_pos
  have h : (0:ℝ) < denomTrig q 119 := by exact_mod_cast denom_pos v 119
  rw [Int.cast_mul,series_correct v,
    show (denomTrig q 119:ℝ)*polyReal f 119 ((p:ℝ)/q)*H/denomTrig q 119 =
      polyReal f 119 ((p:ℝ)/q)*H by field_simp] at r
  rw [div_sub' t.ne',mul_comm (H:ℝ),abs_div,abs_of_pos t]
  exact div_le_div_of_nonneg_right r t.le

lemma trig_seed (u : 0 < p) (v : 0 < q) (b : p ≤ 4*q) :
    |(sine0 p q:ℝ)/(H:ℝ) - sin ((p:ℝ)/q)| ≤ 2/(H:ℝ) ∧
    |(cosine0 p q:ℝ)/(H:ℝ) - cos ((p:ℝ)/q)| ≤ 2/(H:ℝ) := by
  have v0 : 0 < (q:ℝ) := by exact_mod_cast v
  obtain ⟨s,c⟩ := sinCos_dyadic_error (n:=119) (B:=10^116)
    (by positivity : (0:ℝ) < (p:ℝ)/q) ((div_le_iff₀ v0).mpr (by exact_mod_cast b))
    (by decide +kernel) (by decide +kernel)
  norm_num only [Nat.cast_pow, Nat.cast_ofNat] at s c
  have left (f : ℕ → ℤ) (z : ℝ) (h : |z-polyReal f 119 ((p:ℝ)/q)| ≤ 1/10^116) :
      |(seed f p q:ℝ)/(H:ℝ)-z| ≤ 2/(H:ℝ) := by
    have a := seed_correct v p f
    refine (abs_sub_le _ (polyReal f 119 ((p:ℝ)/q)) _).trans ?_
    rw [abs_sub_comm _ z,HR] at *
    linarith only [a,h]
  exact ⟨left (fun k => (trigSigns k).1) _ (by norm_num;exact s),
    left (fun k => (trigSigns k).2) _ (by norm_num;exact c)⟩

end
end SphericalDesigns.Construction.Enclosure


import SphericalDesigns.Enclosure.Trigonometry

/-! Eleven doublings, with integer floors at each step. -/
namespace SphericalDesigns.Construction.Enclosure
open Real
set_option maxHeartbeats 1300000

def twice (z : ℤ × ℤ) : ℤ × ℤ :=
  (2*z.1*z.2/H,(z.2*z.2-z.1*z.1)/H)

def iterTrig (p q : ℕ) : ℕ → ℤ × ℤ
  | 0 => (sine0 p q,cosine0 p q)
  | k+1 => twice (iterTrig p q k)

def trig (p q : ℕ) := iterTrig p (q*2048) 11

noncomputable section
def decode (a : ℤ) := (a:ℝ)/(H:ℝ)
def Approx (z : ℤ × ℤ) (x ε : ℝ) :=
  |decode z.1 - sin x| ≤ ε ∧ |decode z.2 - cos x| ≤ ε

variable {p q k : ℕ} {a b x y ε : ℝ} {z : ℤ × ℤ}

lemma Hpos : 0 < (H:ℝ) := by exact_mod_cast H_pos

lemma down (A : ℤ) : |decode (A/H) - (A:ℝ)/(H:ℝ)^2| ≤ 1/(H:ℝ) := by
  rw [decode,sq,←div_div,←sub_div,abs_div,abs_of_pos Hpos]
  exact div_le_div_of_nonneg_right (floor_scaled _ H_pos) Hpos.le

lemma product (u : |x| ≤ 1) (v : |y| ≤ 1) (r : ε ≤ 1) (l : |a-x| ≤ ε) (h : |b-y| ≤ ε) :
    |a*b-x*y| ≤ 3*ε := by
  have ep := (abs_nonneg _).trans h
  have b2 : |b| ≤ 2 := by linarith only [abs_sub_abs_le_abs_sub b y,h,v,r]
  rw [show a*b-x*y = (a-x)*b+x*(b-y) by ring]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul]
  linarith only [mul_le_mul l b2 (abs_nonneg _) ep,mul_le_mul u h (abs_nonneg _) zero_le_one]

lemma Approx.double (h : Approx z x ε) (r : ε ≤ 1) :
    Approx (twice z) (2*x) (1/(H:ℝ)+6*ε) := by
  have p := Hpos
  have a := product (abs_sin_le_one x) (abs_cos_le_one x) r h.1 h.2
  have b := product (abs_sin_le_one x) (abs_sin_le_one x) r h.1 h.1
  have c := product (abs_cos_le_one x) (abs_cos_le_one x) r h.2 h.2
  constructor
  · rw [twice,sin_two_mul]
    refine (abs_sub_le _ (2*decode z.1*decode z.2) _).trans (add_le_add ?_ ?_)
    · have t := down (2*z.1*z.2)
      push_cast at t
      convert t using 3
      unfold decode;ring
    · rw [mul_assoc,mul_assoc,←mul_sub,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
      linarith only [a]
  · rw [twice,cos_two_mul',sq,sq]
    refine (abs_sub_le _ (decode z.2*decode z.2-decode z.1*decode z.1) _).trans (add_le_add ?_ ?_)
    · have t := down (z.2*z.2-z.1*z.1)
      push_cast at t
      convert t using 3
      unfold decode;ring
    · rw [sub_sub_sub_comm]
      exact (abs_sub ..).trans (by linarith only [b,c])

def tolerance (k : ℕ) := 8^k*2/(H:ℝ)

lemma tol_le (h : k ≤ 11) : tolerance k ≤ 1/10^104 := by
  rw [tolerance,HR]
  refine le_trans (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 8) h) (by norm_num)) (by norm_num)) ?_
  norm_num

lemma iter_bound (u : 0 < p) (v : 0 < q) (b : p ≤ 4*q) (h : k ≤ 11) :
    Approx (iterTrig p q k) (2^k*((p:ℝ)/q)) (tolerance k) := by
  induction k with
  | zero =>
    rw [pow_zero,one_mul,tolerance,pow_zero,one_mul]
    exact trig_seed u v b
  | succ k ih =>
    have l : k ≤ 11 := by omega
    have t := (ih l).double ((tol_le l).trans (by norm_num))
    have d : 1/(H:ℝ)+6*tolerance k ≤ tolerance (k+1) := by
      rw [tolerance,tolerance,pow_succ]
      have p := Hpos
      field_simp
      linarith only [one_le_pow₀ (by norm_num : (1:ℝ) ≤ 8) (n:=k)]
    rw [iterTrig,pow_succ',mul_assoc]
    exact ⟨t.1.trans d,t.2.trans d⟩

theorem trig_correct (u : 0 < p) (v : 0 < q) (b : p ≤ 2000*q) :
    Approx (trig p q) ((p:ℝ)/q) (1/10^104) := by
  have t := iter_bound u (show 0 < q*2048 by positivity) (by omega) (le_refl 11)
  rw [Nat.cast_mul,Nat.cast_ofNat,show (2:ℝ)^11*(p/(q*2048:ℝ)) = p/(q:ℝ) by ring] at t
  exact ⟨t.1.trans (tol_le le_rfl),t.2.trans (tol_le le_rfl)⟩

end
end SphericalDesigns.Construction.Enclosure


import SphericalDesigns.Arc.Choice

/-! Joint bounds on the count and the square of the common multiplier.
The center sinc in the nominal mass cancels one of the two denominators. -/
namespace SphericalDesigns.Construction.Arc
open Real Low SphericalDesigns.Mask.Tail SphericalDesigns.Wind
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

def lowerC (d : ℕ) := 2*(2961/1000*cQ d-2)
def upperC (d : ℕ) := 2*(2974/1000*cQ d/sQ d+2/sQ d^2)

set_option maxHeartbeats 0 in
theorem level_bounds : ∀ d : Fin 304,
    13 ≤ qLo d.val ∧ qLo d.val ≤ qHi d.val ∧
    1/2 ≤ sQ d.val ∧ (d.val ≠ 0 → 1/100 ≤ lQ d.val) := by decide +kernel

noncomputable section
variable {L n d : ℕ} {i : Fin 26} {s S A C M : ℝ}

lemma q_positive (h : d < 304) : 0 < qLo d := lt_of_lt_of_le (by decide) (level_bounds ⟨d,h⟩).1

lemma one_half (h : d < 304) : (1:ℝ)/2 ≤ (sQ d:ℝ) := by
  have u := (Rat.cast_le (K:=ℝ)).mpr (level_bounds ⟨d,h⟩).2.2.1
  push_cast at u;exact u

lemma corr (sp : 1/2 ≤ S) (sl : S ≤ s) (su : s ≤ 1) (ap : 8 ≤ A) (cp : 0 ≤ C)
    (lo : A*s-2 ≤ M) (hi : M ≤ C*s+2) :
    A-2 ≤ M*s⁻¹^2 ∧ M*s⁻¹^2 ≤ C/S+2/S^2 := by
  have lp : 0 < S := by linarith only [sp]
  have p := lp.trans_le sl
  rw [inv_pow,←div_eq_mul_inv]
  constructor
  · rw [le_div_iff₀ (pow_pos p 2)]
    have t : 0 ≤ A*s-2*(1+s) := by
      linarith only [mul_le_mul_of_nonneg_right ap p.le,sp,sl,su]
    nlinarith only [mul_nonneg (sub_nonneg.mpr su) t,lo]
  · refine (div_le_div_of_nonneg_right hi (sq_nonneg s)).trans ?_
    rw [add_div,show C*s/s^2 = C/s by field_simp]
    exact add_le_add (div_le_div_of_nonneg_left cp lp sl)
      (div_le_div_of_nonneg_left (by norm_num) (pow_pos lp 2) (pow_le_pow_left₀ lp.le sl 2))

lemma common_bounds (g : Counts.Grid L n i) (big : 1000 ≤ L) (hd : d < 304) (e : Bool) :
    1 ≤ common L n d e^2 ∧ common L n d e^2 ≤ 1/(sQ d:ℝ)^2 := by
  obtain ⟨l,u⟩ := sinc_lower hd
  obtain ⟨p,q⟩ := sinc_center g big hd
  have v := u.trans p
  have w := v.trans q
  rw [one_div,←inv_pow]
  cases e
  · simp only [common,Bool.false_eq_true,if_false,one_pow]
    exact ⟨le_rfl,one_le_pow₀ (one_le_inv₀ l |>.mpr w)⟩
  · simp only [common,if_true]
    exact ⟨one_le_pow₀ ((one_le_inv₀ (l.trans_le v)).mpr q),
      pow_le_pow_left₀ (inv_nonneg.mpr (l.le.trans v)) (by simpa only [one_div] using one_div_le_one_div_of_le l v) 2⟩

theorem correlated (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (hd : d < 304) (hl : 45 ≤ d) (south : Bool) :
    let j := site n south d
    (lowerC d:ℝ) ≤ 4*(Counts.q L n i j:ℝ)*common L n d true ^2 ∧
    4*(Counts.q L n i j:ℝ)*common L n d true ^2 ≤ (upperC d:ℝ) := by
  have hn := size_n g big
  have dn : d < n := by omega
  have d21 : d ≠ 21 := by omega
  have x := c0_pos d
  obtain ⟨p,q⟩ := sinc_center g big hd
  have sp := (floorSinc_pos hd).trans_le p
  have cp : (8:ℝ) ≤ 2961/1000*c0 d := by
    have l : (45:ℝ) ≤ d := by exact_mod_cast hl
    unfold c0
    linarith only [l]
  obtain ⟨a,b⟩ := abs_le.mp (mass_error g big (by omega : 21 ≤ d) hd south)
  rw [nominal_eq g dn south,massSlack,if_neg d21] at a b
  obtain ⟨u,v⟩ := nominal_factor g
  have l := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right u x.le) sp.le
  have r := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right v x.le) sp.le
  have e := corr (one_half hd) ((sinc_lower hd).2.trans p) q cp
    (by positivity : 0 ≤ 2974/1000*c0 d)
    (M:=(Counts.mass L n i (site n south d):ℝ))
    (by linarith only [a,l]) (by linarith only [b,r])
  dsimp only
  rw [pair_mass g hi big hd hl south,common,if_pos rfl,lowerC,upperC]
  push_cast
  rw [cQ_cast]
  constructor <;> linarith only [e.1,e.2]

end
end SphericalDesigns.Construction.Arc


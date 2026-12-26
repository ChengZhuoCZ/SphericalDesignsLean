import SphericalDesigns.Gram.Rational

/-! Uniform magnitude bounds for rational and real Taylor multipliers. -/
namespace SphericalDesigns.Construction.Gram
open Finset Arc Bessel
set_option maxHeartbeats 1550000
set_option maxRecDepth 24000
noncomputable section

variable {d p : ℕ} {s z : ℝ} {i e : Bool}

lemma b_bound (u : p ≤ 14) : |b p| ≤ 2 := by
  have t : 1 ≤ B := by norm_num [B,Transition.inflation]
  have f : 1 ≤ (p.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos p
  rw [abs_of_pos (b_pos _)]
  refine (div_le_self (pow_nonneg B_pos.le _) f).trans ?_
  exact (pow_le_pow_right₀ t u).trans (by norm_num [B,Transition.inflation])

lemma simple_power (a : 0 ≤ s) (b : s ≤ 1) (p : ℕ) (i : Bool) :
    |power 0 s p i| ≤ 1 := by
  rw [abs_of_nonneg (power_nonneg le_rfl ..)]
  induction p generalizing i with
  | zero => cases i <;> simp [power]
  | succ p ih =>
    rw [Arc.step,zero_mul,zero_add]
    exact mul_le_one₀ (by split;exact le_rfl;exact pow_le_one₀ a b)
      (power_nonneg le_rfl ..) (ih _)

lemma size_small (hd : d < 304) : (sizeBound d:ℝ) ≤ 10^7 := by
  have u : ∀ t : Fin 304, sizeBound t.val ≤ 10^7 := by decide +kernel
  exact_mod_cast u ⟨d,hd⟩

lemma g_bound (hd : d < 304) (i : Bool) (u : p ≤ 14) : |(box d).g i p| ≤ 2 := by
  obtain ⟨z,s,t,_⟩ := admissible_box hd
  have a : 0 ≤ (box d).l := by unfold box lQ; dsimp;push_cast;positivity
  have b : (box d).l ≤ 1 := by
    have q : ∀ d : Fin 304, lQ d.val ≤ 1 := by decide +kernel
    change (lQ d:ℝ) ≤ 1
    exact_mod_cast q ⟨d,hd⟩
  have l := simple_power a b p i
  have r := simple_power s (by linarith only [z,t]) p i
  rw [Box.g,abs_mul,Box.mid,abs_div]
  exact (mul_le_mul (b_bound u)
    (div_le_div_of_nonneg_right ((abs_add_le ..).trans (add_le_add l r)) (abs_nonneg _))
    (by positivity) (by norm_num)).trans (by norm_num)

lemma integer_g_bound (hd : d < 304) (i : Bool) (u : p ≤ 14) : |g d i p| ≤ 3*10^60 := by
  have e := g_error d i p
  have v := g_bound hd i u
  apply (Int.cast_le (R:=ℝ)).mp
  push_cast
  rw [abs_le] at e v ⊢
  constructor <;> linarith only [e.1,e.2,v.1,v.2]

lemma power_pair (a : 0 ≤ z) (b : 0 ≤ s) (h : z+s ≤ 1) (p : ℕ) :
    power z s p false ≤ 1 ∧ power z s p true ≤ p := by
  have f : power z s p false ≤ 1 := by
    have r : |(z+s)^p| ≤ 1 := by
      rw [abs_pow,abs_of_nonneg (add_nonneg a b)]
      exact pow_le_one₀ (add_nonneg a b) h
    have l : |(z-s)^p| ≤ 1 := by
      rw [abs_pow]
      exact pow_le_one₀ (abs_nonneg _) ((abs_sub ..).trans (by
        rwa [abs_of_nonneg a,abs_of_nonneg b]))
    have g := pm_le false r l
    rw [power_id,scale,if_neg Bool.false_ne_true,one_mul] at g
    exact (le_abs_self _).trans g
  refine ⟨f,?_⟩
  clear f
  induction p with
  | zero => simp [power]
  | succ p ih =>
    rw [Arc.step,if_pos rfl,Bool.not_true,one_mul,Nat.cast_add,Nat.cast_one]
    refine add_le_add ((mul_le_of_le_one_left (power_nonneg a ..) (by linarith only [h,b])).trans ih) ?_
    have r : |(z+s)^p| ≤ 1 := by
      rw [abs_pow,abs_of_nonneg (add_nonneg a b)]
      exact pow_le_one₀ (add_nonneg a b) h
    have l : |(z-s)^p| ≤ 1 := by
      rw [abs_pow]
      exact pow_le_one₀ (abs_nonneg _) ((abs_sub ..).trans (by
        rwa [abs_of_nonneg a,abs_of_nonneg b]))
    have g := pm_le false r l
    rw [power_id,scale,if_neg Bool.false_ne_true,one_mul] at g
    exact (le_abs_self _).trans g

lemma h_bound (hd : d < 304) (nz : ¬ (d = 0 ∧ i)) (e : Bool) (u : p ≤ 14) :
    |(box d).h i (epsilon e) p| ≤ 40 := by
  obtain ⟨z,s,t,_⟩ := admissible_box hd
  obtain ⟨l,w⟩ := minScale hd nz
  have a : |power (box d).z (box d).u p i| ≤ 14 := by
    rw [abs_of_nonneg (power_nonneg z ..)]
    cases i
    · exact (power_pair z s t p).1.trans (by norm_num)
    · exact (power_pair z s t p).2.trans (by exact_mod_cast u)
  have y : |epsilon e*((box d).z+(box d).u)^p / scale (box d).l i| ≤ 1 := by
    rw [abs_div,abs_mul,abs_pow,abs_of_nonneg (add_nonneg z s),abs_of_nonneg (eps_bounds e).1,
        abs_of_pos (lt_of_lt_of_le (by norm_num) (l.trans w))]
    exact (div_le_div₀ (by norm_num : (0:ℝ) ≤ 1/1000*1)
      (mul_le_mul (eps_bounds e).2 (pow_le_one₀ (add_nonneg z s) t)
      (by positivity) (by norm_num)) (by norm_num) (l.trans w)).trans (by norm_num)
  rw [Box.h,Box.spread,mul_add,mul_sub]
  have v := g_bound hd i u
  rw [Box.g] at v
  refine (abs_add_le ..).trans ((add_le_add ((abs_sub ..).trans (add_le_add ?_ v)) ?_).trans
    (by norm_num : 2*(14:ℝ)+2+2*1 ≤ 40))
  · rw [abs_mul];exact mul_le_mul (b_bound u) a (abs_nonneg _) (by norm_num)
  · rw [abs_mul];exact mul_le_mul (b_bound u) y (abs_nonneg _) (by norm_num)

end
end SphericalDesigns.Construction.Gram

import SphericalDesigns.Arc.Tail

/-! Row rules and total scalar budget for the entire uniform plan. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Bessel Low
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

variable {a h d m : ℕ} {r : Fin 4} {i e : Bool} {ρ : Tuning}

lemma clip_pos (x : ℝ) : 1/1000 ≤ clip x ∧ clip x ≤ 1 :=
  ⟨le_max_left ..,max_le (by norm_num) (min_le_left ..)⟩

lemma radius_cap (hd : d < endAt r) : (box d).t ≤ (Transition.τ (Transition.g2 r):ℝ) := by
  obtain ⟨_,_,_,_,_,_,_,u,v⟩ := scales ⟨d,hd.trans_le (max_end r)⟩
  unfold endAt at hd
  unfold Transition.g2
  split
  · next t =>
    rw [if_pos t] at hd
    rw [show Transition.τ 1 = 1560 by rfl]
    exact Rat.cast_le.mpr (v hd)
  · rw [show Transition.τ 3 = 1830 by rfl]
    exact Rat.cast_le.mpr u

theorem plan_rules (a h : ℕ) (ρ : Tuning) (hd : d < endAt r) (e i : Bool) :
    (plan r a h ρ (d,e,i)).Rules r := by
  have cap := hd.trans_le (max_end r)
  obtain ⟨_,_,t,f⟩ := admissible_box cap
  unfold plan
  dsimp only
  split
  · exact ⟨zero_lt_one,zero_lt_one,le_rfl,t,f,radius_cap hd⟩
  · next nz =>
    obtain ⟨l,u⟩ := minScale cap nz
    have c := clip_pos (ρ (d,e,i))
    exact ⟨lt_of_lt_of_le (by norm_num) (l.trans u),lt_of_lt_of_le (by norm_num) c.1,
      c.2,t,f,radius_cap hd⟩

lemma pen_cap {R : Row} (p : 1/1000 ≤ R.ρ) (h : |R.W| ≤ sizeBound d) :
    R.penalty ≤ 1001*(sizeBound d:ℝ) := by
  have k := div_le_div_of_nonneg_left (abs_nonneg R.W) (by norm_num) p
  rw [Row.penalty]
  linarith only [k,neg_le_abs R.W,h]

lemma plan_debit (r : Fin 4) (a h : ℕ) (ρ : Tuning) (hd : d < 304) (e i : Bool) (m : ℕ) :
    (plan r a h ρ (d,e,i)).debit m ≤ 8/10^12 := by
  let R := plan r a h ρ (d,e,i)
  by_cases z : d = 0 ∧ i
  · have x : R.W = 0 := by simp only [R,plan,if_pos z]
    exact (R.empty x m 0 (fun _ => 0)).2.trans_le (by norm_num)
  have rh : 1/1000 ≤ R.ρ := by simp only [R,plan,if_neg z];exact (clip_pos _).1
  have wh : |R.W| ≤ sizeBound d := by simp only [R,plan,if_neg z];exact scalar_abs hd r a h e i
  have pe := pen_cap rh wh
  have vp := mul_nonneg (by norm_num : (0:ℝ) ≤ 1001) ((abs_nonneg _).trans wh)
  obtain ⟨l,u⟩ := tail_bounds hd z m e
  have t : R.box.tail R.diff R.η m R.east = (box d).tail i (epsilon e) m e := by
    simp only [R,plan,if_neg z]
  have b := (Rat.cast_le (K:=ℝ)).mpr (budgets ⟨d,hd⟩).2.2.2.2.2
  push_cast at b
  change R.penalty * (R.box.tail R.diff R.η m R.east ^ 2 / 0.001) ≤ _
  rw [t,show (0.001:ℝ) = 1/1000 by norm_num]
  exact (mul_le_mul pe (div_le_div_of_nonneg_right (pow_le_pow_left₀ l u 2) (by norm_num))
    (by positivity) vp).trans b

theorem valid_plan (r : Fin 4) (a h : ℕ) (ρ : Tuning) (m : ℕ) : Valid (plan r a h ρ) r m := by
  refine ⟨fun _ hd => plan_rules a h ρ hd,?_⟩
  unfold allowance
  have d : (labels r).card ≤ 1216 := by
    simp only [labels,card_product,card_range,card_univ,Fintype.card_bool]
    have := max_end r
    omega
  have u : ((labels r).card:ℝ) ≤ 1216 := by exact_mod_cast d
  refine (sum_le_sum (g:=fun _ => (8/10^12:ℝ)) ?_).trans ?_
  · rintro ⟨d,e,i⟩ hz
    have t := mem_range.mp (mem_product.mp hz).1
    exact plan_debit r a h ρ (t.trans_le (max_end _)) e i m
  · rw [sum_const,nsmul_eq_mul]
    linarith only [u]

end
end SphericalDesigns.Construction.Arc


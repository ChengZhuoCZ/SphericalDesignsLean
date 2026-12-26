import SphericalDesigns.Dense.Distance
import SphericalDesigns.Separation

/-! Use L+1 in the distance estimate so even an equator of size
exactly 4L has a strict margin. -/
namespace SphericalDesigns.Dense
open Real Polar Construction.Counts
noncomputable section
set_option maxHeartbeats 600000
set_option maxRecDepth 8192
variable {A : Chart} {g : Spot}

def clearance (A : Chart) := 1/(2*((A.L+1:ℕ):ℝ))

lemma Layout.by_lat (w : Layout A) (x y : Node A)
    (b : 1 < |(A.L:ℝ)*theta x-A.L*theta y|) :
    clearance A < dist (seed x) (seed y) := by
  have h (x : Node A) : ((A.L:ℝ)*theta x)/A.L ∈ Set.Icc 0 π := by
    rw [mul_div_cancel_left₀ _ w.lp.ne']
    exact ⟨(w.north x).1.le,(w.north x).2.le⟩
  have u := scaled_gap (φ:=phi x) (ψ:=phi y) w.lp
    ((by norm_num : (4:ℝ)/5 < 1).trans b) (h x) (h y)
  rw [mul_div_cancel_left₀ _ w.lp.ne',mul_div_cancel_left₀ _ w.lp.ne'] at u
  apply lt_trans _ u
  unfold clearance
  have := w.lp
  exact one_div_lt_one_div_of_lt (by positivity) (by push_cast;linarith)

lemma Layout.pair (w : Layout A) (j : Layer A) (n : Bool)
    (x y : Wing (A.atLayer j)) (ne : x≠y) :
    clearance A < dist (seed (.inl (⟨j,x⟩,n))) (seed (.inl (⟨j,y⟩,n))) := by
  let g := A.atLayer j
  have e (i : Fin g.p) : g.q=g.p := by simp [Spot.p,hasB i]
  have v (x : Wing g) : (g.q:ℝ) < 4*((A.L+1:ℕ):ℝ)*Real.sin (mirror n (beam x).angle) := by
    have f := (w.place j).live x
    have y : Real.sin (mirror n (beam x).angle) = Real.sin (beam x).angle := by
      unfold mirror;split;rfl;rw [sin_pi_sub]
    rw [y,Nat.cast_add,Nat.cast_one]
    exact (f.strict w.high).trans (by linarith only [f.sin_pos])
  have lp : 0 < ((A.L+1:ℕ):ℝ) := by positivity
  rcases x with x|x <;> rcases y with y|y
  · exact single_gap lp x y 0 (fun h => ne (congrArg Sum.inl h)) (v (.inl x))
  · simpa only [zero_add] using paired_gap lp x y 0 (e y) (v (.inl x)) (v (.inr y))
  · rw [dist_comm]
    simpa only [zero_add] using paired_gap lp y x 0 (e x) (v (.inl y)) (v (.inr x))
  · have z := v (.inr x)
    exact single_gap lp x y (1/2) (fun h => ne (congrArg Sum.inr h))
      (θ:=mirror n g.b.angle) (by change (g.p:ℝ) < _;rw [←e x];exact z)

lemma Layout.far (w : Layout A) {j k : Layer A} (r : j < k)
    (x : Wing (A.atLayer j)) (y : Wing (A.atLayer k)) (n : Bool) :
    clearance A < dist (seed (.inl (⟨j,x⟩,n))) (seed (.inl (⟨k,y⟩,n))) := by
  have h := w.different r x y
  apply w.by_lat
  cases n <;> simp only [theta,Dense.level,mirror,Sum.elim_inl,Bool.false_eq_true,if_false,if_true]
  · exact lt_of_lt_of_le (by linarith only [h]) (le_abs_self _)
  · exact lt_of_lt_of_le (by linarith only [h]) (neg_le_abs _)

lemma Layout.equator (w : Layout A) (x : Upper A) (n : Bool) (i : Fin A.mid) :
    clearance A < dist (seed (.inl (x,n))) (seed (.inr i)) := by
  have h : 2 ≤ (A.L:ℝ)*(π/2-Dense.level x) := (w.live x).middle
  apply w.by_lat
  cases n <;> simp only [theta,mirror,Sum.elim_inl,Sum.elim_inr,Bool.false_eq_true,if_false,if_true]
  · exact lt_of_lt_of_le (by linarith only [h]) (le_abs_self _)
  · exact lt_of_lt_of_le (by linarith only [h]) (neg_le_abs _)

theorem Layout.separated (w : Layout A) (x y : Node A) (e : x≠y) :
    clearance A < dist (seed x) (seed y) := by
  rcases x with ⟨x,m⟩|x <;> rcases y with ⟨y,n⟩|y
  · by_cases s : m=n
    · subst n
      obtain ⟨i,x⟩ := x
      obtain ⟨j,y⟩ := y
      rcases lt_trichotomy i j with h|h|h
      · exact w.far h x y m
      · subst j;exact w.pair i m x y (by rintro rfl;contradiction)
      · rw [dist_comm];exact w.far h y x m
    · have a : 2 ≤ (A.L:ℝ)*(π/2-Dense.level x) := (w.live x).middle
      have b : 2 ≤ (A.L:ℝ)*(π/2-Dense.level y) := (w.live y).middle
      apply w.by_lat
      cases m <;> cases n <;> first | contradiction | skip
      all_goals simp only [theta,mirror,Sum.elim_inl,Bool.false_eq_true,if_false,if_true]
      · exact lt_of_lt_of_le (by linarith only [a,b]) (le_abs_self _)
      · exact lt_of_lt_of_le (by linarith only [a,b]) (neg_le_abs _)
  · exact w.equator x m y
  · rw [dist_comm];exact w.equator y n x
  · have b : (A.mid:ℝ) ≤ 4*A.L := by exact_mod_cast w.top
    exact single_gap (by positivity : 0 < ((A.L+1:ℕ):ℝ)) x y 0
      (fun h => e (congrArg Sum.inr h)) (θ:=π/2)
      (by rw [sin_pi_div_two,Nat.cast_add,Nat.cast_one];linarith)

theorem Layout.protected (w : Layout A) (f : Node A → Sphere2)
    (b : ∀ x, dist (f x) (seed x) ≤ (A.r:ℝ)/1000/A.L) : Function.Injective f := by
  apply injective_of_separated_motion seed f ((A.r:ℝ)/1000/A.L)
  · intro x y h
    apply lt_trans _ (w.separated x y h)
    have hi : (A.r:ℝ) ≤ 150 := by exact_mod_cast w.big
    have lo : (127:ℝ) ≤ A.L := by exact_mod_cast w.low
    have := w.lp
    unfold clearance;push_cast
    field_simp
    nlinarith only [hi,lo,mul_le_mul_of_nonneg_right hi this.le]
  · intro x;rw [dist_comm];exact b x

end
end SphericalDesigns.Dense

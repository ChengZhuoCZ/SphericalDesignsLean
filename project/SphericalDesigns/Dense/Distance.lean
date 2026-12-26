import SphericalDesigns.Dense.Seed

/-! Convert the dyadic height inequalities to strict geometric
separation, uniformly for all the finite charts. -/
namespace SphericalDesigns.Dense
open Real Polar
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192
variable {A : Chart} {g h : Spot} {L q : ℕ} {a : Beam}

lemma Foot.strict (w : Foot L q a) (e : L ≤ 999) :
    (q:ℝ) < 4*L*Real.sin a.angle := by
  have u : 4*(L:ℝ)*a.u ≥ (q:ℝ)*Z+2^40 := by
    rw [←cast_U];exact_mod_cast w.lower
  have j : (L:ℝ) ≤ 999 := by exact_mod_cast e
  have b := mul_le_mul_of_nonneg_left (abs_le.mp w.sin_error).2 (Nat.cast_nonneg (α:=ℝ) L)
  apply lt_of_mul_lt_mul_right _ Zpos.le
  linarith only [u,j,b]

lemma tangent_cos {x y : ℝ} (u : 0 < x) (v : y < π/2) (a : x ≤ y) :
    cos x-cos y ≤ sin y*(y-x) := by
  have e : cos x=cos y*cos (y-x)+sin y*sin (y-x) := by
    rw [←cos_sub,sub_sub_cancel]
  have p : 0 ≤ cos y := cos_nonneg_of_mem_Icc ⟨by linarith,v.le⟩
  have s : 0 ≤ sin y := sin_nonneg_of_nonneg_of_le_pi (u.le.trans a) (by linarith)
  rw [e]
  linarith only [mul_le_mul_of_nonneg_left (cos_le_one (y-x)) p,
    mul_le_mul_of_nonneg_left (sin_le (sub_nonneg.mpr a)) s]

lemma Foot.middle (w : Foot L q a) : 2 ≤ (L:ℝ)*(π/2-a.angle) := by
  have z : 2*Z ≤ (L:ℝ)*a.x := by rw [←cast_U];exact_mod_cast w.gap
  rw [←w.exact_cos] at z
  have k : cos a.angle ≤ π/2-a.angle := by
    rw [←sin_pi_div_two_sub]
    exact sin_le (by linarith only [w.range.2])
  apply le_of_mul_le_mul_right _ Zpos
  linarith only [z,mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left k (Nat.cast_nonneg (α:=ℝ) L)) Zpos.le]

lemma Placed.last (w : Placed L g) : Foot L g.q g.last := by
  unfold Spot.last;split
  · exact w.fst
  · exact w.snd (by assumption)

lemma Placed.ordered (w : Placed L g) : g.a.angle ≤ g.last.angle := by
  have z : g.last.x ≤ g.a.x := by
    unfold Spot.last;split;exact le_rfl;exact w.ord (by assumption)
  exact arccos_le_arccos (div_le_div_of_nonneg_right (by exact_mod_cast z) Zpos.le)

lemma Placed.inside (w : Placed L g) (i : Wing g) :
    g.a.angle ≤ (beam i).angle ∧ (beam i).angle ≤ g.last.angle := by
  cases i with
  | inl i => exact ⟨le_rfl,w.ordered⟩
  | inr i =>
    have b : beam (Sum.inr i : Wing g)=g.last := by simp [beam,Spot.b,Spot.last,hasB i]
    rw [b];exact ⟨w.ordered,le_rfl⟩

def Apart (L : ℕ) (g h : Spot) :=
  g.a.angle ≤ g.last.angle ∧ 1 < (L:ℝ)*(h.a.angle-g.last.angle)

instance (L : ℕ) : Trans (Apart L) (Apart L) (Apart L) where
  trans := by
    intro a b c h k
    exact ⟨h.1,by linarith only [h.2,k.2,mul_le_mul_of_nonneg_left k.1 (Nat.cast_nonneg (α:=ℝ) L)]⟩

lemma apart (v : Placed L g) (w : Placed L h) (lp : 0 < (L:ℝ)) (d : Gap L g h) :
    Apart L g h := by
  have p := v.last
  have z := w.fst
  have e : h.a.u+(2:ℝ)^40 ≤ (L:ℝ)*(g.last.x-h.a.x) := by exact_mod_cast d
  rw [←p.exact_cos,←z.exact_cos] at e
  have b : Real.sin h.a.angle < (L:ℝ)*(cos g.last.angle-cos h.a.angle) := by
    apply lt_of_mul_lt_mul_left _ Zpos.le
    linarith only [e,(abs_le.mp z.sin_error).1]
  have y : g.last.angle ≤ h.a.angle := by
    by_contra! q
    have u := cos_lt_cos_of_nonneg_of_le_pi_div_two z.range.1.le p.range.2.le q
    exact (sub_pos.mp (pos_of_mul_pos_right (z.sin_pos.trans b) lp.le)).not_ge u.le
  have c := mul_le_mul_of_nonneg_left (tangent_cos p.range.1 z.range.2 y) lp.le
  exact ⟨v.ordered,lt_of_mul_lt_mul_left (by linarith only [b,c] :
    Real.sin h.a.angle*1 < Real.sin h.a.angle*((L:ℝ)*(h.a.angle-g.last.angle))) z.sin_pos.le⟩

lemma Layout.different (w : Layout A) {j k : Layer A} (e : j < k)
    (x : Wing (A.atLayer j)) (y : Wing (A.atLayer k)) :
    1 < (A.L:ℝ)*((beam y).angle-(beam x).angle) := by
  have h : A.spots.IsChain (Apart A.L) := w.sorted.imp_of_mem_imp
    fun a b u v d => apart (w.has a u) (w.has b v) w.lp d
  have c : Apart A.L (A.atLayer j) (A.atLayer k) := List.pairwise_iff_get.mp h.pairwise j k e
  exact c.2.trans_le (mul_le_mul_of_nonneg_left
    (sub_le_sub ((w.place k).inside y).1 ((w.place j).inside x).2) w.lp.le)

end
end SphericalDesigns.Dense

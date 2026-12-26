import SphericalDesigns.Arc.CheckCells
import SphericalDesigns.Arc.Rounding

/-! The same rational offset estimates apply to any larger denominator
on a symmetric box, and to the prescribed one everywhere else. -/
namespace SphericalDesigns.Construction.Arc
open Real SphericalDesigns.Mask.Tail
open Transition.Geom (Raw)
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 8192

variable {L n d : ℕ} {i : Fin 26} {m M x y z s : ℝ} {b : Raw}

lemma masses (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (h : d < 304) (south : Bool) :
    let m := Counts.mass L n i (site n south d)
    (limits d).lo ≤ m ∧ m ≤ (limits d).hi ∧ denom i d ≤ m ∧ (d < 21 → denom i d = m) := by
  by_cases hd : d < 21
  · obtain ⟨a,t⟩ := (every_raw h hi).1 hd
    rw [denom,if_pos hd] at a t
    simp only [denom,if_pos hd,fixed_mass g big hd]
    exact ⟨a,t,le_rfl,fun _ => True.intro⟩
  · obtain ⟨l,u⟩ := rounded_mass g big h (le_of_not_gt hd) south
    simp only [denom,if_neg hd]
    exact ⟨l,u,l,fun k => (hd k).elim⟩

lemma denom_pos (hi : i.val < 25) (hd : d < 304) : (0:ℝ) < denom i d := by
  have p := (cutoffs ⟨d,hd⟩).1
  have h : 0 < denom i d := by
    by_cases h : d < 21
    · exact p.trans_le ((every_raw hd hi).1 h).1
    · simpa only [denom,if_neg h] using p
  exact_mod_cast h

lemma shrink {a b : ℝ} (p : 0 < M) (le : M ≤ m)
    (l : a ≤ 10^6*x) (r : 10^6*x ≤ b) (ex : M = m ∨ a = -b) :
    a ≤ 10^6*M*(x/m) ∧ 10^6*M*(x/m) ≤ b := by
  have mp := p.trans_le le
  rw [show 10^6*M*(x/m) = 10^6*x*M/m by ring, le_div_iff₀ mp,div_le_iff₀ mp]
  rcases ex with rfl|u
  · exact ⟨mul_le_mul_of_nonneg_right l p.le,mul_le_mul_of_nonneg_right r p.le⟩
  exact ⟨(mul_le_mul_of_nonpos_left le (by linarith only [l,r,u])).trans
    (mul_le_mul_of_nonneg_right l p.le),(mul_le_mul_of_nonneg_right r p.le).trans
    (mul_le_mul_of_nonneg_left le (by linarith only [l,r,u]))⟩

lemma reduced (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (hd : d < 304) (south : Bool) (rep : (sourceBox i d).represented x y) :
    let m := Counts.mass L n i (site n south d)
    (sourceBox i d).represented ((denom i d:ℝ)*(x/m)) ((denom i d:ℝ)*(y/m)) := by
  intro m
  have p := denom_pos hi hd
  have le : (denom i d:ℝ) ≤ m := by exact_mod_cast (masses g hi big hd south).2.2.1
  let b := sourceBox i d
  have e : (denom i d:ℝ) = m ∨ (b.xl:ℝ) = -b.xu ∧ (b.yl:ℝ) = -b.yu := by
    by_cases cap : d < 21
    · exact Or.inl (by exact_mod_cast (masses g hi big hd south).2.2.2 cap)
    · obtain ⟨a,t⟩ := (Source.containment i hi ⟨min 128 d,by omega⟩).2 (by dsimp;omega)
      exact Or.inr ⟨by exact_mod_cast a,by exact_mod_cast t⟩
  obtain ⟨a,t⟩ := shrink p le rep.1 rep.2.1 (e.imp_right And.left)
  obtain ⟨u,v⟩ := shrink p le rep.2.2.1 rep.2.2.2 (e.imp_right And.right)
  unfold Raw.represented
  simp only [←mul_assoc]
  exact ⟨a,t,u,v⟩

lemma range_sq (rep : b.represented x y) :
    (rawMin b:ℝ)^2 ≤ (10^6*x)^2 ∧ (10^6*x)^2 ≤ (b.mx:ℝ)^2 := by
  have l := rep.1
  have r := rep.2.1
  have u : (rawMin b:ℝ) ≤ |10^6*x| := by
    unfold rawMin
    push_cast
    exact max_le (abs_nonneg _) (max_le (l.trans (le_abs_self _))
      ((neg_le_neg r).trans (neg_le_abs _)))
  have v : |10^6*x| ≤ (b.mx:ℝ) := by
    unfold Raw.mx
    push_cast
    exact abs_le.mpr ⟨le_trans (neg_le_neg (le_max_left _ _)) ((neg_abs_le _).trans l),
      r.trans ((le_abs_self _).trans (le_max_right ..))⟩
  have nn : (0:ℝ) ≤ rawMin b := by exact_mod_cast (le_max_left (0:ℤ) (max b.xl (-b.xu)))
  simpa only [sq_abs] using And.intro (pow_le_pow_left₀ nn u 2) (pow_le_pow_left₀ (abs_nonneg _) v 2)

end
end SphericalDesigns.Construction.Arc


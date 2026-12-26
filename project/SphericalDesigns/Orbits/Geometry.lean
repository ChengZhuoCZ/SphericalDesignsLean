import SphericalDesigns.Orbits.Data

/-! Sorting orbit centers by latitude and then arc coordinate makes it
enough to check consecutive pairs. The inequalities hold for the entire
box, including pinned and wall coordinates. -/
namespace SphericalDesigns.Orbits.Cfg
open VerifiedDot
set_option maxHeartbeats 900000
variable {c : Cfg}

lemma Params.ep (p : c.Params) : 0 < c.radius := by
  have := p.up
  unfold radius
  positivity

lemma Params.eu (p : c.Params) : c.radius ≤ 1 :=
  div_le_one_of_le₀ (by exact_mod_cast p.up) (by positivity)

lemma Params.small (p : c.Params) : Small c.kinds c.Z c.V c.radius := by
  have h := p.hp
  have t := p.tp
  have u := p.up
  have lim : (c.B:ℝ)*c.d*c.U ≤ c.H*(c.T:ℝ) := by exact_mod_cast p.scale
  have bound (a : ℤ) (ha : |a| ≤ (c.B:ℤ)) :
      |(a:ℝ)/(c.H*(c.T:ℝ))| * c.d ≤ c.radius := by
    have z : |(a:ℝ)| ≤ c.B := by exact_mod_cast ha
    rw [abs_div,abs_of_pos (by positivity : (0:ℝ)<c.H*(c.T:ℝ)),radius]
    have e := (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right z
      (Nat.cast_nonneg (α:=ℝ) c.d)) (Nat.cast_nonneg (α:=ℝ) c.U)).trans lim
    field_simp
    linarith only [e]
  refine ⟨fun i j => bound _ (signed_le ..), fun i j => bound _ (signed_le ..),?_,?_⟩
  · intro i j eq
    have e : c.activeZ i = false := by simp [activeZ,show (c.X i).kind.equator = true from eq]
    simp [Z,cz,signed_zero e]
  · intro i j eq
    have e : c.activeV i = false := eq
    simp [V,cv,signed_zero e]

lemma Params.room (p : c.Params) (i : Fin c.n) (h : c.checkRoom i = true) :
    Room c.sym (c.kinds i) (c.centers i) c.radius := by
  obtain ⟨z,f,g,v⟩ := of_decide_eq_true h
  have s := p.sp
  have u := p.up
  have bound (a : ℤ) (ha : a.natAbs*c.U+c.S < c.S*c.U) :
      |(a:ℝ)/c.S| + c.radius < 1 := by
    have e : (a.natAbs:ℝ)*c.U+c.S < c.S*(c.U:ℝ) := by exact_mod_cast ha
    rw [Int.cast_natAbs,Int.cast_abs] at e
    rw [abs_div,abs_of_pos (by positivity : (0:ℝ)<c.S),radius]
    field_simp
    linarith only [e]
  refine ⟨bound _ z,?_,?_,?_⟩
  · intro pin
    simp [centers,Sample.center,f pin]
  · intro sy ne
    have e : (c.S:ℝ) < ((c.X i).z:ℝ)*c.U := by exact_mod_cast g sy ne
    change 1/(c.U:ℝ) < ((c.X i).z:ℝ)/c.S
    rwa [div_lt_div_iff₀ (by positivity) (by positivity),one_mul]
  · dsimp only [centers,kinds,Sample.center]
    split
    · next free => exact bound _ (by simpa only [if_pos free] using v)
    · next wall =>
      have e : (c.X i).v.natAbs = c.S := by simpa only [if_neg wall] using v
      have ee := congrArg (Nat.cast (R:=ℝ)) e
      rw [Int.cast_natAbs,Int.cast_abs] at ee
      rw [abs_div,abs_of_pos (by positivity : (0:ℝ)<c.S),ee,div_self (by positivity)]

lemma neighbors (h : checkAll c.checkNext (c.n-1) = true)
    {i j : ℕ} (lt : i < j) (hj : j < c.n) :
    (2:ℤ)*c.S < (c.X j).z*c.U-(c.X i).z*c.U ∨
    ((c.X i).z*c.U = (c.X j).z*c.U ∧ (2:ℤ)*c.S < (c.X j).v*c.U-(c.X i).v*c.U) := by
  have step (k : ℕ) (hk : k < c.n-1) :
      (2:ℤ)*c.S < (c.X (k+1)).z*c.U-(c.X k).z*c.U ∨
      ((c.X k).z*c.U = (c.X (k+1)).z*c.U ∧
        (2:ℤ)*c.S < (c.X (k+1)).v*c.U-(c.X k).v*c.U) := by
    have a := of_decide_eq_true ((checkAll_spec ..).mp h k hk)
    rcases a with a|⟨e,a⟩
    · exact Or.inl (by rwa [sub_mul] at a)
    · exact Or.inr ⟨congrArg (· * (c.U:ℤ)) e,by rwa [sub_mul] at a⟩
  induction j, lt using Nat.le_induction with
  | base => exact step i (by omega)
  | succ j _ ih =>
    have a := ih (by omega)
    have b := step j (by omega)
    omega

lemma Params.sep (p : c.Params) (h : checkAll c.checkNext (c.n-1) = true) :
    separate c.centers c.radius := by
  have s := p.sp
  have u := p.up
  have diff (a b : ℤ) (e : (2:ℤ)*c.S < b*c.U-a*c.U) :
      2*c.radius < |(a:ℝ)/c.S - b/c.S| := by
    have d : (2:ℝ)*c.S < (b:ℝ)*c.U-(a:ℝ)*c.U := by exact_mod_cast e
    rw [abs_sub_comm]
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    unfold radius
    field_simp
    linarith only [d]
  have one (i j : Fin c.n) (lt : i < j) :
      2*c.radius < |(c.centers i).z-(c.centers j).z| ∨
      2*c.radius < |(c.centers i).v-(c.centers j).v| := by
    rcases neighbors h lt j.isLt with z|⟨_,v⟩
    · exact Or.inl (diff _ _ z)
    · exact Or.inr (diff _ _ v)
  intro i j ne
  rcases ne.lt_or_gt with l|l
  · exact one i j l
  · rw [abs_sub_comm,abs_sub_comm (c.centers i).v]
    exact one j i l

end SphericalDesigns.Orbits.Cfg

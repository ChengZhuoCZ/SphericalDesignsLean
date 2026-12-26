import SphericalDesigns.Orbits.Arc

/-! Orbit representatives. The second boolean records a latitude pinned
to the equator. Stabilizers are dealt with by the exact orbit cardinalities. -/
namespace SphericalDesigns.Orbits
open Real Finset Polar
noncomputable section
set_option maxHeartbeats 700000

structure Kind where
  free : Bool
  equator : Bool
  deriving DecidableEq, Repr

def Kind.twice (d : Kind) (sym : Bool) : Bool := sym && !d.equator
def Kind.size (d : Kind) (b : ℕ) (sym : Bool) : ℕ :=
  copies (d.twice sym) * (copies d.free * (2*b))

structure Position where
  z : ℝ
  v : ℝ

structure Valid (sym : Bool) (d : Kind) (x : Position) : Prop where
  inside : |x.z| < 1
  pin : d.equator = true → x.z = 0
  north : sym = true → d.equator = false → 0 < x.z
  arc : ValidArc d.free x.v

abbrev Local (b : ℕ) (sym : Bool) (d : Kind) :=
  Fin (copies (d.twice sym)) × Fin (copies d.free) × Fin (2*b)

def draw (b : ℕ) (sym : Bool) (d : Kind) (x : Position) (j : Local b sym d) : Sphere2 :=
  point b (side j.1 x.z) x.v j.2.1 j.2.2

variable {b : ℕ} {sym : Bool} {d e : Kind} {x y : Position}

lemma local_card (b : ℕ) (sym : Bool) (d : Kind) :
    Fintype.card (Local b sym d) = d.size b sym := by
  simp [Local,Kind.size]

lemma Valid.side_bound (h : Valid sym d x) (r : ℕ) : |side r x.z| < 1 := by
  rw [side_abs]; exact h.inside

lemma Valid.first_coord (h : Valid sym d x) (u : Fin (copies (d.twice sym))) :
    (if sym then |side u x.z| else side u x.z) = x.z := by
  cases sym
  · have z : u.val = 0 := by
      have hi : u.val < 1 := u.isLt
      omega
    simp only [Bool.false_eq_true,if_false,side,z,if_true]
  · rw [if_pos rfl,side_abs]
    apply abs_of_nonneg
    cases a : d.equator
    · exact (h.north rfl a).le
    · exact le_of_eq (h.pin a).symm

lemma Valid.identify (h : Valid sym d x) (g : Valid sym e y) (bp : 0 < b)
    (u : Local b sym d) (v : Local b sym e)
    (eq : draw b sym d x u = draw b sym e y v) : x.z = y.z ∧ x.v = y.v := by
  have c := congrArg (fun p => coord 2 p) eq
  dsimp only [draw] at c
  rw [point_z _ _ _ _ (h.side_bound _),point_z _ _ _ _ (g.side_bound _),
    Complex.ofReal_inj] at c
  have z : x.z = y.z :=
    (h.first_coord u.1).symm.trans (by rw [c]; exact g.first_coord v.1)
  have a := congrArg (fun p => plus p ^ (2*b)) eq
  dsimp only [draw] at a
  rw [horizontal bp _ _ _ (h.side_bound _),horizontal bp _ _ _ (g.side_bound _),c] at a
  have nz := Complex.ofReal_ne_zero.mpr (pow_pos (one_sub_sq (g.side_bound v.1)) b).ne'
  have r := congrArg Complex.re (mul_left_cancel₀ nz a)
  rw [turn_re,turn_re,side_cos,side_cos,
    cos_arccos (abs_le.mp h.arc.bound).1 (abs_le.mp h.arc.bound).2,
    cos_arccos (abs_le.mp g.arc.bound).1 (abs_le.mp g.arc.bound).2] at r
  exact ⟨z,r⟩

lemma sin_side (a : ℕ) (r : ℝ) : sin (side a r) = side a (sin r) := by
  unfold side; split <;> simp

theorem Valid.distinct (h : Valid sym d x) (bp : 0 < b) :
    Function.Injective (draw b sym d x) := by
  rintro ⟨u,a,j⟩ ⟨v,c,k⟩ eq
  have t := congrArg (fun p => coord 2 p) eq
  dsimp only [draw] at t eq
  rw [point_z _ _ _ _ (h.side_bound _),point_z _ _ _ _ (h.side_bound _),
    Complex.ofReal_inj] at t
  have ueq : u = v := by
    apply side_inj _ t
    intro b
    simp [Kind.twice] at b
    exact (h.north b.1 b.2).ne'
  subst v
  have p := congrArg (fun p => plus p ^ (2*b)) eq
  dsimp only at p
  rw [horizontal bp _ _ _ (h.side_bound _),horizontal bp _ _ _ (h.side_bound _)] at p
  have nz := Complex.ofReal_ne_zero.mpr (pow_pos (one_sub_sq (h.side_bound u)) b).ne'
  have r := congrArg Complex.im (mul_left_cancel₀ nz p)
  rw [turn_im,turn_im,sin_side,sin_side] at r
  have aeq : a = c := by
    apply side_inj _ r
    intro f
    have av := h.arc
    rw [ValidArc,if_pos f] at av
    rw [sin_arccos]
    exact (Real.sqrt_pos.mpr (one_sub_sq av)).ne'
  subst c
  have jk : j = k := onRing_injective (2*b) (by omega) _
    (base_nonzero bp a x.v (h.side_bound u)) eq
  rw [jk]

def pole : Sphere2 := latlon 0 0

lemma Valid.away (h : Valid sym d x) (u : Local b sym d) : draw b sym d x u ≠ pole := by
  intro e
  have z := congrArg (fun p => coord 2 p) e
  dsimp only [draw,pole] at z
  rw [point_z _ _ _ _ (h.side_bound _)] at z
  change ((side u.1 x.z:ℝ):ℂ) = ((cos 0:ℝ):ℂ) at z
  rw [Complex.ofReal_inj,cos_zero] at z
  have a := h.side_bound u.1
  rw [z,abs_one] at a
  exact (lt_irrefl _ a)

end
end SphericalDesigns.Orbits

import SphericalDesigns.Orbits.Fast.Recurrence

/-! Reuse one fixed alias order through a consecutive set of moment
rows. The row labels are compared to the exact enumeration. -/
namespace SphericalDesigns.Orbits.Fast.Band
noncomputable section
set_option maxHeartbeats 1000000
variable (c : Cfg)

def value (r k i : ℕ) : Mag :=
  ((common c r k i).mul (C c.S (c.X i).v r)).scale (c.weights i)

def vp (r k i : ℕ) : Mag :=
  ((common c r k i).mul (D c.S (c.X i).v r)).scale (c.factor k i)

def zp (r k i : ℕ) : Mag :=
  ((common c r (Nat.sub k 1) i).mul (C c.S (c.X i).v r)).scale
    (Nat.mul (Nat.mul (c.factor k i) k) c.S)

def zn (r k i : ℕ) : Mag :=
  let a := c.X i
  let w := Nat.mul c.b r
  let z := (Mag.power a.z (Nat.add k 1)).mul (Mag.power (a.q c.S) (Nat.sub w 1))
  (z.mul (C c.S a.v r)).scale
    (Nat.mul (Nat.mul (Nat.mul (c.factor k i) 2) w) c.S)

def dz (r k i : ℕ) : ℕ := quotient c.A (den c.S c.b r k)
    (Nat.add (zp c r k i).lhs (zn c r k i).rhs)
    (Nat.add (zp c r k i).rhs (zn c r k i).lhs)

def dv (r k i : ℕ) : ℕ := quotient c.A (den c.S c.b r k)
    (vp c r k i).lhs (vp c r k i).rhs

def gap (r k : ℕ) :=
  let D := den c.S c.b r k
  let l := Nat.mul (k+1) (Nat.add (sum (fun i => (value c r k i).lhs) c.n)
    (Nat.mul (polarTerm c.sym r) D))
  let m := Nat.add (Nat.mul (k+1) (sum (fun i => (value c r k i).rhs) c.n))
    (Nat.mul (c.target r k) D)
  dist l m

def test (r k i : ℕ) :=
  Nat.ble (Nat.mul (Nat.mul 4 c.T) (gap c r k)) (den c.S c.b r k) && c.checkQuad r k &&
  all (fun m => inside c.A (dz c r k m) && inside c.A (dv c r k m)) c.n &&
  all (linear c i (pack c.K (dz c r k) c.n) (pack c.K (dv c r k) c.n)) c.d

lemma test_eq (r k i : ℕ) : test c r k i = Fast.test c r k i := by
  have ez : dz c r k = Fast.dz c r k := by
    funext h
    simp only [dz,Fast.dz,zp,Fast.zp,zn,Fast.zn,C_eq]
  have ev : dv c r k = Fast.dv c r k := by
    funext h
    simp only [dv,Fast.dv,vp,Fast.vp,D_eq]
  simp only [test,Fast.test,gap,Fast.gap,ez,ev,value,Fast.value,C_eq]

def part (a r k s n : ℕ) :=
  Fast.all (fun j =>
    let idx := Nat.add a j
    let m := Nat.add k (Nat.mul s j)
    let x := lookup c.rows idx ⟨0,0⟩
    Nat.beq x.r r && Nat.beq x.k m && test c r m idx) n

variable {c} {a r k s n : ℕ}

lemma valid (h : part c a r k s n = true) : Chunk c a n := by
  constructor
  simp only [part,block,all_eq,checkAll_spec,Bool.and_eq_true,Nat.beq_eq] at h ⊢
  intro i hi
  obtain ⟨⟨l,m⟩,e⟩ := h i hi
  rw [l,m,← test_eq]
  exact e

end
end SphericalDesigns.Orbits.Fast.Band

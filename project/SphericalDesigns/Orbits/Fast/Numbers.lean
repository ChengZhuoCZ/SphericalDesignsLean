import SphericalDesigns.Orbits.Fast.Signs

/-! Numeric forms for the base residual and two derivatives. -/
namespace SphericalDesigns.Orbits.Fast
noncomputable section
set_option maxHeartbeats 800000
variable (c : Cfg)

def common (r k i : ℕ) : Mag :=
  let a := c.X i
  (Mag.power a.z k).mul (Mag.power (a.q c.S) (Nat.mul c.b r))

def value (r k i : ℕ) : Mag :=
  ((common c r k i).mul (Mag.ofInt (chebNum c.S (c.X i).v r))).scale (c.weights i)

def vp (r k i : ℕ) : Mag :=
  ((common c r k i).mul (Mag.ofInt (derivNum c.S (c.X i).v r))).scale (c.factor k i)

def zp (r k i : ℕ) : Mag :=
  ((common c r (Nat.sub k 1) i).mul (Mag.ofInt (chebNum c.S (c.X i).v r))).scale
    (Nat.mul (Nat.mul (c.factor k i) k) c.S)

def zn (r k i : ℕ) : Mag :=
  let a := c.X i
  let w := Nat.mul c.b r
  let z := (Mag.power a.z (Nat.add k 1)).mul (Mag.power (a.q c.S) (Nat.sub w 1))
  (z.mul (Mag.ofInt (chebNum c.S a.v r))).scale
    (Nat.mul (Nat.mul (Nat.mul (c.factor k i) 2) w) c.S)

def dz (r k i : ℕ) : ℕ := quotient c.A (den c.S c.b r k)
    (Nat.add (zp c r k i).lhs (zn c r k i).rhs)
    (Nat.add (zp c r k i).rhs (zn c r k i).lhs)

def dv (r k i : ℕ) : ℕ := quotient c.A (den c.S c.b r k)
    (vp c r k i).lhs (vp c r k i).rhs

lemma value_eq (r k i : ℕ) :
    (value c r k i).eval = (c.weights i:ℤ)*(c.X i).num c.S c.b r k := by
  simp only [value,common,Mag.eval_scale,Mag.eval_mul,Mag.eval_power,Mag.eval_int]
  rfl

lemma vp_eq (r k i : ℕ) :
    (vp c r k i).eval = (c.factor k i:ℤ)*(c.X i).numV c.S c.b r k := by
  simp only [vp,common,Mag.eval_scale,Mag.eval_mul,Mag.eval_power,Mag.eval_int]
  rfl

lemma zp_eq (r k i : ℕ) :
    (zp c r k i).eval - (zn c r k i).eval = (c.factor k i:ℤ)*(c.X i).numZ c.S c.b r k := by
  simp only [zp,zn,common,Mag.eval_scale,Mag.eval_mul,Mag.eval_power,Mag.eval_int]
  simp only [Nat.mul_eq,Nat.add_eq,Nat.sub_eq,Sample.numZ,pow_succ,Int.natCast_mul,
    Nat.cast_ofNat]
  ring

variable {c}

lemma z_eq (p : c.Params) (r k i : ℕ) (h : inside c.A (dz c r k i) = true) :
    (c.jz r k i).natAbs ≤ c.A ∧ dz c r k i = c.dz r k i := by
  apply quotient_ok (p.dpos ..) h
  change (↑((zp c r k i).lhs + (zn c r k i).rhs):ℤ) -
    ↑((zp c r k i).rhs + (zn c r k i).lhs) = _
  rw [← zp_eq,← Mag.decompose,← Mag.decompose,Int.natCast_add,Int.natCast_add]
  ring

lemma v_eq (p : c.Params) (r k i : ℕ) (h : inside c.A (dv c r k i) = true) :
    (c.jv r k i).natAbs ≤ c.A ∧ dv c r k i = c.dv r k i :=
  quotient_ok (p.dpos ..) h ((Mag.decompose _).trans (vp_eq c r k i))

end
end SphericalDesigns.Orbits.Fast

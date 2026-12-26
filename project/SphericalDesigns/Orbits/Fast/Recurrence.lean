import SphericalDesigns.Orbits.Fast.Check

/-! A single recurrence for the two scaled polynomial sequences.
Each signed value is carried as a difference of naturals. -/
namespace SphericalDesigns.Orbits.Fast
noncomputable section
set_option maxHeartbeats 800000

structure Delta where
  p : ℕ
  n : ℕ

namespace Delta
def eval (x : Delta) := (x.p:ℤ)-x.n
def add (x y : Delta) : Delta := ⟨Nat.add x.p y.p, Nat.add x.n y.n⟩
def sub (x y : Delta) : Delta := ⟨Nat.add x.p y.n, Nat.add x.n y.p⟩
def mul (x : Delta) (k : ℕ) : Delta := ⟨Nat.mul x.p k, Nat.mul x.n k⟩
def twice (x : Delta) (v : ℤ) : Delta :=
  let y := x.mul (Nat.mul 2 v.natAbs)
  bif negative v then ⟨y.n,y.p⟩ else y
def data (x : Delta) : Mag := ⟨Nat.ble (Nat.add x.p 1) x.n,dist x.p x.n⟩

lemma eval_add (x y : Delta) : (x.add y).eval = x.eval + y.eval := by
  simp only [add,eval,Nat.add_eq,Int.natCast_add]; ring

lemma eval_sub (x y : Delta) : (x.sub y).eval = x.eval - y.eval := by
  simp only [sub,eval,Nat.add_eq,Int.natCast_add]; ring

lemma eval_mul (x : Delta) (k : ℕ) : (x.mul k).eval = k * x.eval := by
  simp only [mul,eval,Nat.mul_eq,Int.natCast_mul]; ring

lemma eval_twice (x : Delta) (v : ℤ) : (x.twice v).eval = 2*v*x.eval := by
  cases v with
  | ofNat k => change (x.mul (2*k)).eval = 2*(k:ℤ)*x.eval; simp [eval_mul]
  | negSucc k =>
    change (↑x.n * ((2:ℤ)*(k+1))) - ↑x.p * ((2:ℤ)*(k+1)) = _
    rw [Int.negSucc_eq,eval]; ring

lemma data_eq (x : Delta) : x.data = Mag.ofInt x.eval := by
  have e (a : ℤ) : negative a = true ↔ a < 0 := by
    cases a <;> simp [negative]
  have f : Nat.ble (Nat.add x.p 1) x.n = negative x.eval := by
    rw [Bool.eq_iff_iff,Nat.ble_eq,e,eval,Nat.add_eq]
    omega
  unfold data Mag.ofInt
  rw [f,dist_eq]
  rfl

end Delta

structure State where
  t0 : Delta
  t1 : Delta
  d0 : Delta
  d1 : Delta

def init (S : ℕ) (v : ℤ) : State :=
  ⟨⟨1,0⟩,⟨(Mag.ofInt v).lhs,(Mag.ofInt v).rhs⟩,⟨0,0⟩,⟨S,0⟩⟩

def next (S : ℕ) (v : ℤ) (x : State) : State :=
  ⟨x.t1,(x.t1.twice v).sub (x.t0.mul (S*S)), x.d1,
    ((x.t1.mul (2*S)).add (x.d1.twice v)).sub (x.d0.mul (S*S))⟩

def iter (S : ℕ) (v : ℤ) (r : ℕ) : State := Nat.rec (init S v) (fun _ => next S v) r

lemma iter_eq (S : ℕ) (v : ℤ) (r : ℕ) :
    (iter S v r).t0.eval = chebNum S v r ∧
    (iter S v r).t1.eval = chebNum S v (r+1) ∧
    (iter S v r).d0.eval = derivNum S v r ∧
    (iter S v r).d1.eval = derivNum S v (r+1) := by
  induction r with
  | zero =>
    have e := (Mag.decompose _).trans (Mag.eval_int v)
    simp [iter,init,Delta.eval,chebNum,derivNum,e]
  | succ r ih =>
    rw [show iter S v (r+1) = next S v (iter S v r) from rfl]
    obtain ⟨a,b,c,d⟩ := ih
    simp only [next,Delta.eval_sub,Delta.eval_add,Delta.eval_twice,Delta.eval_mul,a,b,c,d,
      true_and,Int.natCast_mul,Nat.cast_ofNat]
    rw [chebNum,derivNum]
    simp [pow_two]

def C (S : ℕ) (v : ℤ) (r : ℕ) := (iter S v r).t0.data
def D (S : ℕ) (v : ℤ) (r : ℕ) := (iter S v r).d0.data

lemma C_eq (S : ℕ) (v : ℤ) (r : ℕ) : C S v r = Mag.ofInt (chebNum S v r) := by
  rw [C,Delta.data_eq,(iter_eq S v r).1]

lemma D_eq (S : ℕ) (v : ℤ) (r : ℕ) : D S v r = Mag.ofInt (derivNum S v r) := by
  rw [D,Delta.data_eq,(iter_eq S v r).2.2.1]

end
end SphericalDesigns.Orbits.Fast

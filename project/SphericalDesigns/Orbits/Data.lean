import SphericalDesigns.Orbits.Integers
import SphericalDesigns.VerifiedDot.Signed

/-! Integer certificates for a finite degree. Their dimensions and rows
are checked against an enumeration derived from the total degree. -/
namespace SphericalDesigns.Orbits
open Finset VerifiedDot
set_option maxHeartbeats 900000

def checkAll (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n+1 => checkAll f n && f n

lemma checkAll_spec (f : ℕ → Bool) (n : ℕ) :
    checkAll f n = true ↔ ∀ i < n, f i = true := by
  induction n with
  | zero => simp [checkAll]
  | succ n ih =>
    rw [checkAll,Bool.and_eq_true,ih]
    constructor
    · rintro ⟨a,b⟩ i hi
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h|rfl
      · exact a i h
      · exact b
    · exact fun h => ⟨fun i k => h i (by omega), h n (by omega)⟩

def natSum (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => natSum f n + f n

def intSum (f : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => intSum f n + f n

lemma natSum_eq (f : ℕ → ℕ) (n : ℕ) : natSum f n = ∑ i : Fin n, f i := by
  rw [Fin.sum_univ_eq_sum_range]
  induction n <;> simp [natSum,sum_range_succ, *]

lemma intSum_eq (f : ℕ → ℤ) (n : ℕ) : intSum f n = ∑ i : Fin n, f i := by
  rw [Fin.sum_univ_eq_sum_range]
  induction n <;> simp [intSum,sum_range_succ, *]

/-- S scales the centers, U is the reciprocal of the radius, T multiplies
the equations, and H and J are the inverse and Jacobian scales.
A and B offset the two signed digit arrays and K is the radix exponent. -/
structure Cfg where
  t : ℕ
  b : ℕ
  sym : Bool
  n : ℕ
  d : ℕ
  S : ℕ
  U : ℕ
  T : ℕ
  H : ℕ
  J : ℕ
  A : ℕ
  B : ℕ
  K : ℕ
  splitAt : ℕ
  X : ℕ → Sample
  C : ℕ → ℕ

namespace Cfg
variable (c : Cfg)

def rows : List Row :=
  (List.range (c.t / (2*c.b) + 1)).flatMap fun r =>
    ((List.range (c.t - 2*c.b*r + 1)).filter
      (fun k => decide (0 < r+k ∧ keep c.sym k))).map (fun k => ⟨r,k⟩)

def row (i : ℕ) : Row := c.rows.getD i ⟨0,0⟩

lemma covers (bp : 0 < c.b) (dim : c.rows.length = c.d) :
    Covers c.t c.b c.sym (fun i : Fin c.d => c.row i) := by
  intro r k pos lt keepk
  have hr : r ≤ c.t / (2*c.b) := (Nat.le_div_iff_mul_le (by positivity)).mpr (by
    rw [mul_comm]; omega)
  have hm : (⟨r,k⟩ : Row) ∈ c.rows := by
    apply List.mem_flatMap.mpr
    refine ⟨r,List.mem_range.mpr (by omega), List.mem_map.mpr ⟨k,?_,rfl⟩⟩
    exact List.mem_filter.mpr ⟨List.mem_range.mpr (by omega), decide_eq_true ⟨pos,keepk⟩⟩
  obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hm
  refine ⟨⟨i,by omega⟩,?_⟩
  simpa [row,List.getD,List.getElem?_eq_getElem hi] using he

def kinds (i : Fin c.n) : Kind := (c.X i).kind

noncomputable def centers (i : Fin c.n) : Position := (c.X i).center c.S

def activeZ (i : ℕ) := !(c.X i).kind.equator
def activeV (i : ℕ) := (c.X i).kind.free
def rawV (j : ℕ) := c.C j >>> c.splitAt

def cz (i j : ℕ) := signed c.K c.B c.activeZ (c.C j) i
def cv (i j : ℕ) := signed c.K c.B c.activeV (c.rawV j) i

noncomputable def Z (i : Fin c.n) (j : Fin c.d) : ℝ := (c.cz i j : ℝ) / (c.H * (c.T:ℝ))
noncomputable def V (i : Fin c.n) (j : Fin c.d) : ℝ := (c.cv i j : ℝ) / (c.H * (c.T:ℝ))
noncomputable def radius : ℝ := 1/(c.U:ℝ)

def weights (i : ℕ) := (c.X i).kind.size c.b c.sym

def checkParams := decide (0 < c.b ∧ 0 < c.S ∧ 0 < c.U ∧ 0 < c.T ∧ 0 < c.H ∧ 0 < c.J ∧
    c.B*c.d*c.U ≤ c.H*c.T ∧ Fits c.K c.A c.B c.n ∧ c.rows.length = c.d ∧
    natSum c.weights c.n + poles c.sym = (c.t+1)^2)

def checkRoom (i : ℕ) : Bool :=
  let a := c.X i
  decide (a.z.natAbs*c.U+c.S < c.S*c.U ∧
    (a.kind.equator = true → a.z = 0) ∧
    (c.sym = true → a.kind.equator = false → (c.S:ℤ) < a.z*c.U) ∧
    (if a.kind.free then a.v.natAbs*c.U+c.S < c.S*c.U else a.v.natAbs = c.S))

def checkNext (i : ℕ) : Bool :=
  let p := c.X i
  let q := c.X (i+1)
  decide ((2:ℤ)*c.S < (q.z-p.z)*c.U ∨
    (p.z = q.z ∧ (2:ℤ)*c.S < (q.v-p.v)*c.U))

def checkGeometry := c.checkParams && checkAll c.checkRoom c.n && checkAll c.checkNext (c.n-1)

structure Params : Prop where
  bp : 0 < c.b
  sp : 0 < c.S
  up : 0 < c.U
  tp : 0 < c.T
  hp : 0 < c.H
  jp : 0 < c.J
  scale : c.B*c.d*c.U ≤ c.H*c.T
  fits : Fits c.K c.A c.B c.n
  dim : c.rows.length = c.d
  card : count c.b c.sym c.kinds = (c.t+1)^2

lemma params (h : c.checkParams = true) : c.Params := by
  obtain ⟨a,b,u,t,w,j,k,f,d,m⟩ := of_decide_eq_true h
  rw [natSum_eq] at m
  exact ⟨a,b,u,t,w,j,k,f,d,m⟩

end Cfg
end SphericalDesigns.Orbits

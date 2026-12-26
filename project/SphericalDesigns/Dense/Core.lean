import SphericalDesigns.Dense.Basic

/-! Integer check of consecutive lower bounds. Each change is an
outer product. The two east contributions are kept separately until
their lower and upper multipliers have been applied. -/
namespace SphericalDesigns.Dense
noncomputable section
set_option maxRecDepth 32768

/-- The constant part, positive east terms, and negative east terms.
Each is an increment from the preceding group. -/
structure Update where
  main : List Duo
  east : List Duo
  loss : List Duo
  fee : List Duo

structure Plan where
  lo : Nat
  hi : Nat
  change : Update
  factor : List Batch

/-- Two rows of the continuous norm, including its scalar coefficient. -/
structure Baseline where
  main : Int
  east : Int

structure State where
  main : Int
  east : Int
  loss : Int

def State.zero : State := ⟨0,0,0⟩

def move (z : State) (u : Nat) (v : Update) : State :=
  ⟨z.main + row v.main u, z.east + row v.east u, z.loss + row v.loss u⟩

def matRow (u : Nat) (R : Baseline) (z : State) (p : Plan) : Int :=
  z.main + z.east * (Nat.mul p.lo p.lo : Nat) +
    z.loss * (Nat.mul p.hi p.hi : Nat) + row p.change.fee u -
    R.main - R.east * (Nat.mul p.hi p.hi : Nat)

/-- All d entries fit signed fields of b+1 bits. -/
def limit (d b : Nat) (z : Int) : Bool :=
  let pad := Nat.shiftLeft (ones d) b
  let x := z + (pad : Int)
  let mask := Nat.mul (ones d) (Nat.sub (Nat.shiftLeft 2 b) 1)
  Nat.beq (Nat.land x.toNat mask) x.toNat && decide (0 ≤ x)

def ident (u b : Nat) : Nat := Nat.shiftLeft 1 (Nat.add (Nat.mul 256 u) b)

def verify (d u : Nat) (R : Baseline) (z : State) (p : Plan) : Bool :=
  limit d 155 (matRow u R z p - factorRow p.factor u * 1048576 -
    (ident u 168 : Int))

def stepAll (d u : Nat) (R : Baseline) (ps : List Plan) : State → Bool :=
  List.rec (motive:=fun _ => State → Bool) (fun _ => true)
    (fun p _ next z =>
      let w := move z u p.change
      verify d u R w p && next w) ps

def run (d : Nat) (R : Nat → Baseline) (ps : List Plan) (u : Nat) : Bool :=
  stepAll d u (R u) ps State.zero

def steps (d : Nat) (R : Nat → Baseline) (ps : List Plan) (a b : Nat) : Bool :=
  every (fun i => run d R ps (Nat.add a i)) b

def totalRows (d : Nat) (R : Nat → Baseline) (ps : List Plan) :=
  ∀ u, u < d → run d R ps u = true

def groupFit (d : Nat) (ps : List Plan) := ps.all fun p => factorFit d p.factor

def During (f : Nat → Bool) (a b : Nat) := ∀ u, a ≤ u → u < b → f u = true

theorem During.trans {a b c : Nat} {f : Nat → Bool} (p : During f a b) (q : During f b c) :
    During f a c := by
  intro u l t
  exact (Nat.lt_or_ge u b).elim (p u l) (fun h => q u h t)

theorem every_true {f : Nat → Bool} {n : Nat} (a : every f n = true) :
    ∀ i, i < n → f i = true := by
  induction n with
  | zero => intros;omega
  | succ n ih =>
    change (f n && every f n) = true at a
    rw [Bool.and_eq_true] at a
    intro i hi
    by_cases e : i = n
    · exact e.symm ▸ a.1
    · exact ih a.2 i (by omega)

theorem verify_steps {d a b : Nat} {R : Nat → Baseline} {ps : List Plan}
    (h : steps d R ps a (b-a) = true) : During (run d R ps) a b := by
  intro i l r
  have t := every_true (f:=fun j => run d R ps (Nat.add a j)) (n:=b-a) h (i-a) (by omega)
  change run d R ps (a+(i-a)) = true at t
  rwa [Nat.add_sub_of_le l] at t

theorem to_total {d : Nat} {R : Nat → Baseline} {ps : List Plan}
    (h : During (run d R ps) 0 d) : totalRows d R ps :=
  fun u => h u (Nat.zero_le _)

end
end SphericalDesigns.Dense

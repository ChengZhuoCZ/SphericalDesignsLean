import SphericalDesigns.Orbits.Chunks

/-! Primitive recursors for finite checks. Their computational behavior
is used only in the kernel. -/
namespace SphericalDesigns.Orbits.Fast
open VerifiedDot
noncomputable section
set_option maxHeartbeats 800000

def after {α : Type} (xs : List α) (i : ℕ) : List α :=
  Nat.rec xs (fun _ rest => rest.tail) i

def lookup {α : Type} (xs : List α) (i : ℕ) (x : α) : α := (after xs i).headD x

lemma lookup_eq {α : Type} (xs : List α) (i : ℕ) (x : α) :
    lookup xs i x = xs.getD i x := by
  have e : after xs i = xs.drop i := by
    induction i with
    | zero => simp [after]
    | succ i ih =>
      change (after xs i).tail = _
      simp [ih]
  simp [lookup,e,List.getD]

def all (f : ℕ → Bool) (n : ℕ) : Bool := Nat.rec true (fun i b => b && f i) n

def sum (f : ℕ → ℕ) (n : ℕ) : ℕ := Nat.rec 0 (fun i a => Nat.add a (f i)) n

def pack (K : ℕ) (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  Nat.rec 0 (fun i a => Nat.add (Nat.shiftLeft a K) (f i)) n

def store (K : ℕ) (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  Nat.rec 0 (fun i a => Nat.add a (Nat.shiftLeft (f i) (Nat.mul K i))) n

lemma all_eq (f : ℕ → Bool) (n : ℕ) : all f n = checkAll f n := by
  induction n with
  | zero => rfl
  | succ n ih => change (all f n && f n) = _; rw [ih,checkAll]

lemma sum_eq (f : ℕ → ℕ) (n : ℕ) : sum f n = natSum f n := by
  induction n with
  | zero => rfl
  | succ n ih => change sum f n + f n = _; rw [ih,natSum]

lemma pack_eq (K : ℕ) (f : ℕ → ℕ) (n : ℕ) : pack K f n = revWord (2^K) f n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (pack K f n <<< K) + f n = _
    rw [ih,revWord,Nat.shiftLeft_eq]

lemma store_eq (K : ℕ) (f : ℕ → ℕ) (n : ℕ) : store K f n = word (2^K) f n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change store K f n + (f n <<< (K*n)) = _
    rw [ih,word,Nat.shiftLeft_eq,Nat.pow_mul]

def masked (K B : ℕ) (active : ℕ → Bool) (n data : ℕ) :=
  Nat.add (Nat.land (store K (fun i => if active i then 2*B-1 else 0) n) data)
    (store K (fun i => if active i then 0 else B) n)

lemma masked_eq (K B : ℕ) (active : ℕ → Bool) (n data : ℕ) :
    masked K B active n data = column K B active n data := by
  unfold masked
  rw [store_eq,store_eq]
  rfl

end
end SphericalDesigns.Orbits.Fast

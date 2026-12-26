import SphericalDesigns.Moments.Wronskian

/-! Horizontal propagation is checked by exact integer identities. -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure
set_option maxHeartbeats 1600000
set_option exponentiation.threshold 1800

def change (n X Y s k : ℕ) :=
  fields n X 1 + fields n X 0 - mulOdd n k (fields n Y s)
def err₂ (i a c j : ℕ) := rowDigit c (j+1)+rowDigit c j -
    (2*(col i j:ℤ)+5)*rowDigit a (j+1)
def err₃ (i c h j : ℕ) := rowDigit h (j+1)+rowDigit h j -
    (2*(col i j:ℤ)+3)*rowDigit c j

variable {n i j : ℕ} {t : ℤ}

lemma change_eq (u : n ≤ 1081) (X Y s k : ℕ) :
    change n X Y s k = zword 768 n (fun j => rowDigit X (j+1)+rowDigit X j -
      (2*(col k j:ℤ)+1)*rowDigit Y (j+s)) := by
  rw [change,fields_eq,fields_eq,fields_eq,mulOdd_eq u _
    (fun j _ => (rowDigit_bound Y (j+s)).trans (by norm_num)),zadd,zsub]
  rfl

lemma change_two (i a c : ℕ) :
    change (width i) c a 1 (i+2) = zword 768 (width i) (err₂ i a c) := by
  rw [change_eq ((width_le _).trans (by decide))]
  apply zcongr
  intro j _
  simp only [err₂,show col (i+2) j = col i j+2 by unfold col;omega,Nat.cast_add,Nat.cast_ofNat]
  ring

lemma change_three (i c h : ℕ) :
    change (width i) h c 0 (i+1) = zword 768 (width i) (err₃ i c h) := by
  rw [change_eq ((width_le _).trans (by decide))]
  apply zcongr
  intro j _
  simp only [err₃,bump,Nat.cast_add,Nat.cast_one,add_zero]
  ring

theorem test_two (a c : ℕ) (eq : change (width i) c a 1 (i+2) = 0) (l : j < width i) :
    rowDigit c (j+1)+rowDigit c j = (2*(col i j:ℤ)+5)*rowDigit a (j+1) := by
  rw [change_two] at eq
  apply sub_eq_zero.mp
  refine zzero (K:=768) (n:=width i) (f:=err₂ i a c) (i:=j) ?_ eq l
  intro k p
  have g := (width_iff ..).mp p
  exact sum_limit₂ (by omega) (rowDigit_bound ..) (rowDigit_bound ..) (rowDigit_bound ..)

theorem test_three (c h : ℕ) (eq : change (width i) h c 0 (i+1) = 0) (l : j < width i) :
    rowDigit h (j+1)+rowDigit h j = (2*(col i j:ℤ)+3)*rowDigit c j := by
  rw [change_three] at eq
  apply sub_eq_zero.mp
  refine zzero (K:=768) (n:=width i) (f:=err₃ i c h) (i:=j) ?_ eq l
  intro k p
  have g := (width_iff ..).mp p
  exact sum_limit₁ (by omega) (rowDigit_bound ..) (rowDigit_bound ..) (rowDigit_bound ..)

structure Line where
  a : ℕ
  c : ℕ
  h : ℕ
  deriving Inhabited

def starter (t : ℤ) (X i : ℕ) (r s : Line) : Prop :=
  if i = 2160 then rowDigit r.a 0 = 0 ∧ rowDigit r.h 0 = 0
  else |zdiag t (data X) i (rowDigit r.a 0) (rowDigit s.a 0)| ≤ 2^40 ∧
    rowDigit r.h 0 = zhigh t (data X) i (rowDigit s.h 0) (rowDigit r.c 0)

def check (t : ℤ) (X i : ℕ) (r s : Line) : Prop :=
  starter t X i r s ∧ rowDigit r.c 0 = zadj t (data X) i (rowDigit r.a 0) ∧
  small 768 (width i) 40 (residual t X i r.a) = true ∧
  change (width i) r.c r.a 1 (i+2) = 0 ∧ change (width i) r.h r.c 0 (i+1) = 0

instance (t : ℤ) (X i : ℕ) (r s : Line) : Decidable (starter t X i r s) := by
  unfold starter;infer_instance
instance (t : ℤ) (X i : ℕ) (r s : Line) : Decidable (check t X i r s) := by
  unfold check;infer_instance

abbrev Lines := ℕ → Line
def tab (l : Lines) (w : Line → ℕ) : Grid := fun i => rowDigit (w (l i))

theorem combine {l : Lines} {X : ℕ} (u : |t| ≤ 2000000)
    (q : ∀ i ≤ 2160, check t X i (l i) (l (i+1))) :
    IntegerCheck t (data X) (tab l Line.a) (tab l Line.c) (tab l Line.h) := by
  have stop := (q 2160 le_rfl).1
  rw [starter,if_pos rfl] at stop
  have beginRow (i) (h : i < 2160) :
      |zdiag t (data X) i (rowDigit (l i).a 0) (rowDigit (l (i+1)).a 0)| ≤ 2^40 ∧
      rowDigit (l i).h 0 = zhigh t (data X) i (rowDigit (l (i+1)).h 0) (rowDigit (l i).c 0) := by
    have v := (q i h.le).1
    rwa [starter,if_neg h.ne] at v
  exact ⟨stop.1,stop.2,fun i h => (beginRow i h).1,
    fun i j v => test_one u (by unfold col at v;omega) X _ (q i (by unfold col at v;omega)).2.2.1
      ((width_iff ..).mpr v),
    fun i h => (q i h).2.1,
    fun i j v => test_two _ _ (q i (by unfold col at v;omega)).2.2.2.1 ((width_iff ..).mpr v),
    fun i h => (beginRow i h).2,
    fun i j v => test_three _ _ (q i (by unfold col at v;omega)).2.2.2.2 ((width_iff ..).mpr v)⟩

end SphericalDesigns.Construction.Moments

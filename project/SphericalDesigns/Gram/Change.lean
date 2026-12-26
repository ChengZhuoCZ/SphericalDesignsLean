import SphericalDesigns.Gram.Directory
import SphericalDesigns.Gram.Flat

/-! Relating a list of changes to two directory selections. A level
can be skipped only when the two references agree and no coefficient
of any of the listed changes is active there. -/
namespace SphericalDesigns.Construction.Gram.Change
open Low
set_option maxHeartbeats 1650000
set_option maxRecDepth 24576

def initial (D : Directory) : Option Selection → Weights
  | none => 0
  | some s => truncated (endAt s.r) (s.weights D)

def code (d : ℕ) (e : Bool) : Option Selection → Option ℕ
  | none => none
  | some s => if d < endAt s.r then some (keys s.x d e) else none

def overlay : List Patch → Weights
  | [] => 0
  | x::xs => x.w + overlay xs

def quiet (ps : List Patch) (d : ℕ) := ps.all fun x => x.key d == 0

def same (D : Directory) (s : Option Selection) (t : Selection)
    (ps : List Patch) (d : ℕ) (e : Bool) : Prop :=
  if quiet ps d && (code d e s == code d e (some t)) then True else
    ∀ p : Fin 17, initial D s d e p.val + overlay ps d e p.val = initial D (some t) d e p.val

instance (D : Directory) (s : Option Selection) (t : Selection)
    (ps : List Patch) (d : ℕ) (e : Bool) : Decidable (same D s t ps d e) := by
  unfold same;infer_instance

def run (D : Directory) (s : Option Selection) (t : Selection)
    (ps : List Patch) (l n : ℕ) :=
  ∀ j : Fin n, ∀ e, same D s t ps (l+j.val) e

instance (D : Directory) (s : Option Selection) (t : Selection)
    (ps : List Patch) (l n : ℕ) : Decidable (run D s t ps l n) := by
  unfold run;infer_instance

variable {D : Directory} {s : Option Selection} {t : Selection}
  {ps : List Patch} {d l n m : ℕ} {e : Bool} {V : Bank} {A B : Sheet}

lemma initial_code (D : Directory) (s : Option Selection) (d : ℕ) (e : Bool) (p : ℕ) :
    initial D s d e p = ((code d e s).map (fun i => (D i).val p)).getD 0 := by
  cases s with
  | none => rfl
  | some u =>
    simp only [initial,code,truncated]
    split <;> rfl

lemma quiet_zero (h : quiet ps d = true) (e : Bool) (p : ℕ) : overlay ps d e p = 0 := by
  induction ps with
  | nil => rfl
  | cons u us ih =>
    simp only [quiet,List.all_cons,Bool.and_eq_true,beq_iff_eq] at h
    rw [overlay,Pi.add_apply,Pi.add_apply,Pi.add_apply,ih h.2,add_zero,Patch.w]
    simp [h.1]

lemma equal (h : same D s t ps d e) (p : ℕ) (a : p < 17) :
    initial D s d e p + overlay ps d e p = initial D (some t) d e p := by
  unfold same at h
  split at h
  · next u =>
    simp only [Bool.and_eq_true,beq_iff_eq] at u
    rw [quiet_zero u.1,add_zero,initial_code,u.2,initial_code]
  · exact h ⟨p,a⟩

lemma append (a : run D s t ps l n) (b : run D s t ps (l+n) m) : run D s t ps l (n+m) := by
  intro j
  by_cases h : j.val < n
  · exact a ⟨j,h⟩
  · have u := b ⟨j.val-n,by omega⟩
    dsimp only at u
    rwa [show l+n+(j.val-n)=l+j.val by omega] at u

theorem result (a : Exact V (initial D s) A) (b : Exact V (overlay ps) B)
    (ok : run D s t ps 0 304) : Exact V (initial D (some t)) (A+B) := by
  apply (a.add b).rename
  intro d hd e p hp
  have u := ok ⟨d,hd⟩ e
  rw [zero_add] at u
  exact equal u p hp

end SphericalDesigns.Construction.Gram.Change

import SphericalDesigns.Dense.Sums

/-! A three-part invariant for the matrix after every group. -/
namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

def M (D : Data) (u i : ℕ) :=
  100*(D.mid:ℤ) * outer (dim D) 83 D.bank.middle u i
def addM (D : Data) (o : Option ℕ) (u i : ℕ) := if o = none then 0 else M D u i

def accV (D : Data) (count : ℕ) (o : Option ℕ) (u i : ℕ) :=
  collectSites (dim D) V D.bank.groups o u i + basis (dim D) (D.bank.poly.take count) u i
def accH (D : Data) (o : Option ℕ) (u i : ℕ) :=
  collectSites (dim D) H D.bank.groups o u i + addM D o u i
def accJ (D : Data) (o : Option ℕ) (u i : ℕ) :=
  collectSites (dim D) J D.bank.groups o u i
def accF (D : Data) (l h u i : ℕ) :=
  fees (dim D) D.L l h D.bank.groups u i +
    if l=0 ∧ u=0 ∧ i=0 then 1000 * (one*one) else 0

def ledger (D : Data) (c : ℕ) (o : Option ℕ) (u : ℕ) : State :=
  ⟨zword 256 (dim D) (accV D c o u),zword 256 (dim D) (accH D o u),
    zword 256 (dim D) (accJ D o u)⟩

variable {D : Data} {u c l h : ℕ}

lemma ledger_initial (D : Data) (u : ℕ) : ledger D 0 none u = State.zero := by
  simp [ledger,accV,accH,accJ,zword,collectSites,basis,addM,prev,blank,V,H,J,State.zero]

lemma main_up (v : Shape D) (m : u < dim D) (b : c ≤ l/2) (o : Option ℕ) :
    row (addon D c l o).main u = zword 256 (dim D)
      (fun i => basis (dim D) (D.bank.poly.take (l/2)) u i -
        basis (dim D) (D.bank.poly.take c) u i) := by
  have r := row_poly ((D.bank.poly.drop c).take (l/2-c))
    (fun y h => v.poly y (List.mem_of_mem_drop (List.mem_of_mem_take h))) m
  simp only [addon]
  rw [r]
  apply zcongr;intro i _
  have e : D.bank.poly.take (l/2) = D.bank.poly.take c ++
      (D.bank.poly.drop c).take (l/2-c) := by
    rw [←List.take_add, Nat.add_sub_of_le b]
  rw [e,basis_append,add_sub_cancel_left]

lemma east_up (v : Shape D) (m : u < dim D) (o : Option ℕ) :
    row (addon D c l o).east u =
      zword 256 (dim D) (fun i => M D u i - addM D o u i) := by
  cases o with
  | none =>
    change row [pair (dim D) D.bank.middle (100*D.mid)] u = _
    rw [row_pair _ _ v.middle (by decide) m,row_empty,add_zero,packed_outer _ v.middle (by decide)]
    exact zcongr fun _ _ => by simp [M,addM]
  | some k => simp [addon,row_empty,zword,addM]

lemma fee_up (v : Shape D) (m : u < dim D) (o : Option ℕ) :
    row (addon D c l o).fee u = zword 256 (dim D)
      (fun i => if l=0 ∧ u=0 ∧ i=0 then 1000 * (one*one) else 0) := by
  by_cases e : l = 0
  · simpa [addon,e] using one_digit v.width.1 m
  · simp [addon,e,zword,row_empty]

lemma state_eq {a b c x y z : ℤ} (p : a=x) (q : b=y) (r : c=z) :
    State.mk a b c = State.mk x y z := by rw [p,q,r]

theorem transition (v : Shape D) (m : u < dim D) (b : c ≤ l/2) (o : Option ℕ) (h : ℕ) :
    move (ledger D c o u) u (required D c o l h) = ledger D (l/2) (some h) u ∧
    row (required D c o l h).fee u = zword 256 (dim D) (accF D l h u) := by
  obtain ⟨a,t,j,f⟩ := sums (lo:=l) (hi:=h) (L:=D.L) _ v.small m o (addon D c l o)
  constructor
  · simp only [move,ledger,required]
    simp only [a,t,j,main_up v m b,east_up v m o,show (addon D c l o).loss = [] by rfl,
      row_empty,add_zero,zadd]
    refine state_eq ?_ ?_ ?_
    · refine zcongr fun i _ => ?_
      simp only [net,accV]
      ring
    · refine zcongr fun i _ => ?_
      simp only [net,accH,show addM D (some h) u i = M D u i by simp [addM]]
      ring
    · refine zcongr fun i _ => ?_
      simp only [net,accJ]
      ring
  · rw [required,f,fee_up v m o,zadd];rfl

end
end SphericalDesigns.Dense

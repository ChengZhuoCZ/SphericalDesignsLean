import SphericalDesigns.Dense.Matrix
import SphericalDesigns.Dense.Probe

/-! Select one band for any requested order in the parity class.
The same plan is used for every row of the matrix. -/
namespace SphericalDesigns.Dense
noncomputable section
set_option maxHeartbeats 2100000
set_option maxRecDepth 8192

lemma equal_list (s t : List Duo) (w : s.isEqv t equalDuo = true) : s=t := by
  induction s generalizing t with
  | nil => cases t <;> first | rfl | contradiction
  | cons p s ih =>
    cases t with
    | nil => contradiction
    | cons q t =>
      change (equalDuo p q && s.isEqv t equalDuo) = true at w
      rw [Bool.and_eq_true,equalDuo,Bool.and_eq_true,Nat.beq_eq,Nat.beq_eq] at w
      rw [Prod.ext w.1.1 w.1.2,ih t w.2]

lemma update_eq {r s : Update} (w : Dense.compare r s = true) : r=s := by
  cases r;cases s
  simp only [Dense.compare,Bool.and_eq_true] at w
  obtain ⟨⟨⟨a,b⟩,c⟩,e⟩ := w
  rw [equal_list _ _ a,equal_list _ _ b,equal_list _ _ c,equal_list _ _ e]

def Certified (D : Data) (m : ℕ) :=
  ∃ (l h : ℕ) (bs : List Batch), l ≤ m ∧ m ≤ h ∧ h < D.L ∧
    l%2 = D.p ∧ h%2 = D.p ∧
    ∀ u < dim D, ∀ i < dim D, |err D l h bs u i| ≤ 2^155

def Covered (D : Data) (m : ℕ) (strict : Prop) :=
  ∃ (l h : ℕ) (bs : List Batch), l ≤ m ∧ m ≤ h ∧ h < D.L ∧
    l%2 = D.p ∧ h%2 = D.p ∧ (strict → l = 0 → h = 0) ∧
    ∀ u < dim D, ∀ i < dim D, |err D l h bs u i| ≤ 2^155

variable {D : Data} {m k c : ℕ} {ps : List Plan} {o : Option ℕ}

lemma find {strict : Prop} (v : Shape D) (q : k ≤ m) (r : m < D.L)
    (e : m%2 = D.p) (a : k%2 = D.p) (b : c ≤ k/2)
    (f : groupFit (dim D) ps = true) (j : chain D ps k c o = true)
    (w : ∀ u < dim D, stepAll (dim D) u (base integralTable D u)
      ps (ledger D c o u) = true)
    (start : strict → k = 0 → singletonFirst ps = true) : Covered D m strict := by
  induction ps generalizing k c o with
  | nil =>
    change Nat.ble D.L k = true at j
    have := Nat.ble_eq.mp j
    omega
  | cons p ps ih =>
    change (factorFit (dim D) p.factor && groupFit (dim D) ps) = true at f
    rw [Bool.and_eq_true] at f
    change (linked D k c o p && chain D ps (p.hi+2) (p.lo/2) (some p.hi)) = true at j
    simp only [Bool.and_eq_true,linked,beq_iff_eq,Nat.ble_eq] at j
    obtain ⟨⟨⟨⟨⟨y,z⟩,l⟩,t⟩,d⟩,j⟩ := j
    subst k
    have g := update_eq d
    have fwd (u : ℕ) (x : u < dim D) :
        verify (dim D) u (base integralTable D u) (ledger D (p.lo/2) (some p.hi) u) p = true ∧
        stepAll (dim D) u (base integralTable D u) ps (ledger D (p.lo/2) (some p.hi) u) = true := by
      specialize w u x
      change (verify _ _ _ (move (ledger D c o u) u p.change) p &&
        stepAll (dim D) u (base integralTable D u) ps (move (ledger D c o u) u p.change)) =
          true at w
      rw [g,(transition v x b o p.hi).1,Bool.and_eq_true] at w
      exact w
    by_cases stop : m ≤ p.hi
    · refine ⟨p.lo,p.hi,p.factor,q,stop,by omega,a,by omega,
        fun t l => beq_iff_eq.mp (start t l),?_⟩
      intro u x
      exact verify_spec v x z (by have := v.high;omega) f.1
        (g ▸ (transition v x b o p.hi).2) (fwd u x).1
    · exact ih (by omega) (by omega) (by omega) f.2 j (fun _ x => (fwd _ x).2) (by intros;omega)

theorem Witness.certified (w : Witness integralTable D) (v : Shape D)
    (r : m < D.L) (e : m%2 = D.p) : Certified D m := by
  obtain ⟨ps,f,j,y⟩ := w
  obtain ⟨l,h,bs,q,s,t,b,p,_,z⟩ := find (strict:=False) v (by omega : D.p ≤ m)
    r e (by have := v.bit;omega) (Nat.zero_le _) f j
    (by intro i h;rw [ledger_initial];exact y i h) (by simp)
  exact ⟨l,h,bs,q,s,t,b,p,z⟩

theorem Passed.covered (w : Passed integralTable D ps) (v : Shape D)
    (r : m < D.L) (e : m%2 = D.p) (z : D.p = 0 → singletonFirst ps = true) :
    Covered D m True := by
  exact find v (by omega : D.p ≤ m) r e (by have := v.bit;omega) (Nat.zero_le _) w.form w.same
    (by intro i h;rw [ledger_initial];exact w.all i h) (fun _ => z)


end
end SphericalDesigns.Dense

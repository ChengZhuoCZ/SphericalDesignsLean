import SphericalDesigns.Gram.Bank

/-! The seventeen weights depend only on the two channel coefficients
and their tuning parameters at this level. Repeated choices can share
one proof of the rational products. -/
namespace SphericalDesigns.Construction.Gram
open Low Finset
set_option maxHeartbeats 1500000
set_option maxRecDepth 24000

structure Quote where
  d : ℕ
  e : Bool
  c₀ : ℚ
  c₁ : ℚ
  t₀ : ℚ
  t₁ : ℚ
  vals : Array ℤ
  deriving Inhabited

namespace Quote
def val (q : Quote) (p : ℕ) := (q.vals[p]?).getD 0
def coeff (q : Quote) (i : Bool) := if i then q.c₁ else q.c₀
def tune (q : Quote) (i : Bool) := if i then q.t₁ else q.t₀
def price (q : Quote) (i : Bool) (p : ℕ) :=
  (|q.coeff i|/q.tune i-q.coeff i) * (widthQ q.d q.e i / (999/1000)) * hQ q.d q.e i p

def realCost (q : Quote) (p : ℕ) :=
  if p < 15 then -(q.price false p+q.price true p)
  else q.coeff (p == 16)-q.tune (p == 16)*|q.coeff (p == 16)|

def good (q : Quote) : Prop :=
  ∀ p : Fin 17, q.val p.val = floor (10^32*q.realCost p.val)

def matchesSpec (q : Quote) (S : Spec) (d : ℕ) (e : Bool) : Prop :=
  q.d = d ∧ q.e = e ∧ q.c₀ = S.sc d e false ∧ q.c₁ = S.sc d e true ∧
    q.t₀ = S.rho d e false ∧ q.t₁ = S.rho d e true

instance (q : Quote) : Decidable q.good := by unfold good;infer_instance
instance (q : Quote) (S : Spec) (d : ℕ) (e : Bool) : Decidable (q.matchesSpec S d e) := by
  unfold matchesSpec;infer_instance

theorem exact {q : Quote} {S : Spec} {d p : ℕ} {e : Bool} (h : q.good)
    (u : q.matchesSpec S d e) (l : p < 17) : q.val p = S.w d e p := by
  obtain ⟨a,b,c,v,t,r⟩ := u
  have co (i : Bool) : q.coeff i = S.sc d e i := by cases i;exact c;exact v
  have tu (i : Bool) : q.tune i = S.rho d e i := by cases i;exact t;exact r
  have z := h ⟨p,l⟩
  simp only [realCost,price,co,tu,a,b] at z
  exact z

end Quote

abbrev Directory := ℕ → Quote
abbrev Keys := ℕ → Bool → ℕ

def fromKeys (D : Directory) (M : Keys) : Weights := fun d e p => (D (M d e)).val p
def listed (D : Directory) (M : Keys) (N : ℕ) (S : Spec) (d : ℕ) (e : Bool) :=
  M d e < N ∧ (D (M d e)).matchesSpec S d e

instance (D : Directory) (M : Keys) (N : ℕ) (S : Spec) (d : ℕ) (e : Bool) :
    Decidable (listed D M N S d e) := by unfold listed;infer_instance

theorem fromKeys_fit {D : Directory} {M : Keys} {N : ℕ} {S : Spec}
    (dOK : ∀ k < N, (D k).good)
    (mOK : ∀ i < endAt S.r, ∀ e, listed D M N S i e) :
    WeightsFit (fromKeys D M) S := by
  intro d hd e p hp
  exact Quote.exact (dOK _ (mOK d hd e).1) (mOK d hd e).2 hp

end SphericalDesigns.Construction.Gram

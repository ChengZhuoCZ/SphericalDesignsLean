import SphericalDesigns.Forcing.Site

/-! In each monomial one factor absorbs the actual mass. This
avoids an upper bound on the mass of an equatorial group. -/
namespace SphericalDesigns.Construction.Forcing
open Real SphereCert.Support BoxFFT Counts Arc Latitude Multipliers
noncomputable section
set_option maxHeartbeats 1700000
set_option maxRecDepth 65536

def mono (i : Fin 26) (d p q : ℕ) :=
  if p=0 then mulOut B (secondScaled i d) (powBox (second i d) (q-1))
  else mulOut B (argX (sourceBox i d))
    (mulOut B (powBox (first i d) (p-1)) (powBox (second i d) q))

def oneTerm (i : Fin 26) (d : ℕ) (t : Term) := mulOut B (rq t.1) (mono i d t.2.1 t.2.2)
def addTerms (i : Fin 26) (d : ℕ) : List Term → ZBox
  | [] => Deficit.zero
  | t :: ts => plusB (oneTerm i d t) (addTerms i d ts)
def poly (i : Fin 26) (d k : ℕ) := addTerms i d (terms k)

variable {i : Fin 26} {d m k : ℕ} {x y : ℝ}

def active (t : Term) := decide (0 < t.2.1+t.2.2)

set_option maxHeartbeats 0 in
lemma active_all : ∀ n : Fin 16, (terms n.val).all active = true := by decide +kernel

lemma Local.monomial (h : Local i d m x y) (p q : ℕ) (u : 0 < p+q) :
    (mono i d p q).Holds B ((m:ℝ)*(z m x)^p*(varianceInput d m x y)^q) := by
  obtain ⟨a,b,c,e⟩ := h.cells
  rw [mono]
  split
  · rename_i hp
    obtain ⟨r,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show q ≠ 0 by omega)
    rw [hp,pow_zero,mul_one,pow_succ]
    convert mulOut_sound bpos e (pow_holds b r) using 1
    ring
  · obtain ⟨r,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show p ≠ 0 by assumption)
    rw [pow_succ]
    convert mulOut_sound bpos c (mulOut_sound bpos (pow_holds a r) (pow_holds b q)) using 1
    ring

lemma Local.list (h : Local i d m x y) (ts : List Term) (ok : ts.all active = true) :
    (addTerms i d ts).Holds B ((m:ℝ)*(ts.map (value (z m x) (varianceInput d m x y))).sum) := by
  induction ts with
  | nil => simp [addTerms,Deficit.zero,ZBox.Holds]
  | cons t ts ih =>
    simp only [List.all_cons,Bool.and_eq_true,active,decide_eq_true_eq] at ok
    have p := mulOut_sound bpos (rq_sound t.1) (h.monomial _ _ ok.1)
    rw [addTerms,List.map_cons,List.sum_cons,mul_add]
    refine plusB_sound ?_ (ih ok.2)
    convert p using 1
    rw [value];ring

theorem Local.poly_ok (h : Local i d m x y) (lo : 3 ≤ k) (hi : k ≤ 15)
    (var : halfSpace d m x y ^ 2 = 1/4 + 2*varianceInput d m x y - z m x^2) :
    (poly i d k).Holds B (Bridge.ordinary d m x y k) := by
  rw [Bridge.ordinary,nonlinear_coefficients lo hi _ _ _ var,add_sub_cancel_left]
  exact h.list _ (active_all ⟨k,by omega⟩)

end
end SphericalDesigns.Construction.Forcing

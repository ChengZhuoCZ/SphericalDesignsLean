import Mathlib.Tactic
import Mathlib.Data.Nat.Sqrt

namespace SphereCert.Support
/-- Signed nearest-integer division, round ties up. Numerator may be negative. -/
def nearest (a b : ℤ) := (2*a+b)/(2*b)

theorem nearest_residual (a : ℤ) {b : ℤ} (hb : 0<b) :
    |2*(a-nearest a b*b)|≤b := by
  have pos : 0<2*b := by linarith
  have l := Int.ediv_mul_le (2*a+b) pos.ne'
  have u := Int.lt_ediv_add_one_mul_self (2*a+b) pos
  change nearest a b*(2*b)≤2*a+b at l
  change 2*a+b<(nearest a b+1)*(2*b) at u
  apply abs_le.mpr;constructor <;> nlinarith only [l,u]

/-- Round a positive square root to the nearest integer using its certified floor;
the error in the squared diagonal is at most the chosen root, including ties. -/
def rootNearest (v k : ℤ) := if v-k^2≤k then k else k+1

theorem rootNearest_residual {v k:ℤ} (hk : 0≤k) (hl:k^2≤v) (hu:v<(k+1)^2) :
    |v-(rootNearest v k)^2| ≤ rootNearest v k := by
  by_cases h:v-k^2≤k
  · simp only [rootNearest,if_pos h];exact abs_le.mpr ⟨by linarith,h⟩
  · have hc : k+1≤v-k^2 := by omega
    have uu : v≤(k+1)^2-1 := by omega
    simp only [rootNearest,if_neg h];apply abs_le.mpr;constructor <;> nlinarith only [hk,hl,uu,hc]

/-- For an executable positive radicand, Nat.sqrt itself gives the two required bounds. -/
theorem nearestNatSqrt_residual (v:ℕ) :
    |(v:ℤ) - rootNearest v v.sqrt ^ 2| ≤ rootNearest v v.sqrt := by
  apply rootNearest_residual (by positivity)
  · exact_mod_cast Nat.sqrt_le' v
  · exact_mod_cast Nat.lt_succ_sqrt' v

/-- Endpoint residual certificate via a schematic majorant; use after checking each
block is a correctly rounded recurrence. One needs neither a second inverse solve
nor another floating-point eigenvalue computation. -/
theorem rowSum_le_dim {d:ℕ} {B:ℤ} {g:Fin d→Fin d→ℤ}
    (bound:∀ i j, |g i j|≤B) (i:Fin d) : ∑ j, |g i j| ≤ d*B := by
  calc
    _ ≤ ∑ _j : Fin d, B := Finset.sum_le_sum (fun j _ => bound i j)
    _ = _ := by simp

#print axioms nearest_residual
#print axioms nearestNatSqrt_residual
#print axioms rowSum_le_dim
end SphereCert.Support

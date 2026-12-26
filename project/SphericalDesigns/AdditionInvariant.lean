import SphericalDesigns.AngularLadder

open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section

def addWeight (l m:ℕ) : ℂ := ((l-m).factorial:ℂ)/(l+m).factorial
lemma addWeight_zero (l:ℕ) : addWeight l 0=1 := by simp [addWeight,Nat.factorial_ne_zero]
lemma addWeight_balance {l m : ℕ} (h:m<l) :
    addWeight l (m+1)*downCoeff l m=addWeight l m := by
  obtain ⟨k,rfl⟩ : ∃ k,l=m+k+1 := ⟨l-m-1,by omega⟩
  unfold addWeight downCoeff
  rw [show m+k+1-(m+1)=k by omega,show m+k+1-m=k+1 by omega,
    show m+k+1+(m+1)=m+k+1+m+1 by omega,Nat.factorial_succ (m+k+1+m),Nat.factorial_succ k]
  push_cast
  have t : (m:ℂ)+k+1+m+1≠0 := by exact_mod_cast Nat.succ_ne_zero (m+k+1+m)
  have f : ((m+k+1+m).factorial:ℂ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  field_simp;ring

/-- p+,p-,q+,q- chains have the same angular Jacobi matrix.
Its weighted product is skew-adjoint: each edge flux cancels with its
neighbor, including the anomalous unsplit m=0 row. -/
def mixedMode (A B C D:ℕ→ℂ) (m:ℕ):ℂ:= A m*D m+B m*C m
def edgeFlux (A B C D:ℕ→ℂ) (m:ℕ):ℂ:=
  A (m+1)*D m + A m*D (m+1) + B (m+1)*C m + B m*C (m+1)

lemma flux_deriv {A B C D:ℕ→ℝ→ℂ} (s:ℝ) (l m:ℕ)
    (d : ∀ W∈([A,B,C,D]:List (ℕ→ℝ→ℂ)), HasDerivAt (W (m+1))
      ((-W (m+2) s + downCoeff l m * W m s)/2) s) :
    HasDerivAt (fun r=>mixedMode (A · r) (B · r) (C · r) (D · r) (m+1))
      ((-edgeFlux (A · s) (B · s) (C · s) (D · s) (m+1)
        +downCoeff l m*edgeFlux (A · s) (B · s) (C · s) (D · s) m)/2) s := by
  have x := ((d A (by simp)).mul (d D (by simp))).add ((d B (by simp)).mul (d C (by simp)))
  convert x using 1
  unfold edgeFlux;ring

lemma cancel_chain (l:ℕ) (e:ℕ→ℂ) {k:ℕ} (h:k≤l) :
   -e 0/2 + (∑ m∈Finset.range k, addWeight l (m+1)*
      ((-e (m+1)+downCoeff l m*e m)/2)) = -addWeight l k*e k/2 := by
  induction k with
  | zero => simp [addWeight_zero]
  | succ k ih =>
    rw [Finset.sum_range_succ, ←add_assoc,ih (by omega)]
    linear_combination (e k)/2*(addWeight_balance (by omega : k<l))

end
end SphericalDesigns.Polar

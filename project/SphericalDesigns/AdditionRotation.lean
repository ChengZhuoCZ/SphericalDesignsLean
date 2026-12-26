import SphericalDesigns.RotationLadders
import Mathlib.Analysis.Calculus.MeanValue
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section

def fullKernel (l:ℕ) (p q:Dir):ℂ :=
  fm p l 0 true*fm q l 0 true+
  ∑ j∈Finset.range l,addWeight l (j+1)*
    mixedMode (fun m =>fm p l m true) (fun m=>fm p l m false)
      (fun m=>fm q l m true) (fun m=>fm q l m false) (j+1)

lemma fullKernel_yDerivative (l:ℕ) (p q:Dir) (s:ℝ) :
    HasDerivAt (fun r=>fullKernel (l+1) (turnY p r) (turnY q r)) 0 s := by
  let L:=l+1
  let A (m:ℕ) := waveY p L m true
  let B (m:ℕ) := waveY p L m false
  let C (m:ℕ) := waveY q L m true
  let D (m:ℕ) := waveY q L m false
  let V (m:ℕ) (r:ℝ) := mixedMode (A · r) (B · r) (C · r) (D · r) m
  let E (m:ℕ) := edgeFlux (A · s) (B · s) (C · s) (D · s) m
  have dV (j:ℕ) : HasDerivAt (V (j+1)) ((-E (j+1)+downCoeff L j*E j)/2) s := by
    apply flux_deriv
    intro W hw
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hw
    rcases hw with rfl|rfl|rfl|rfl <;> apply waveYSucc
  have ab : A 0 s = B 0 s := fm_zero_order (turnY p s) L
  have cd : C 0 s = D 0 s := fm_zero_order (turnY q s) L
  have Etop : E L=0 := by simp [E,edgeFlux,A,B,C,D,waveY,fm_top]
  have dBase : HasDerivAt (fun r=>A 0 r*C 0 r) (-E 0/2) s := by
    have hh:= (waveYzero p L s).mul (waveYzero q L s)
    convert hh using 1
    change -edgeFlux (A · s) (B · s) (C · s) (D · s) 0/2 =
      (-A 1 s-B 1 s)/2*C 0 s+A 0 s*((-C 1 s-D 1 s)/2)
    unfold edgeFlux
    simp only [Nat.zero_add,←ab,←cd];ring
  have d := dBase.add (HasDerivAt.fun_sum (u:=Finset.range L) fun j _ =>
    (dV j).const_mul (addWeight L (j+1)))
  have hc:= cancel_chain L E (le_refl L)
  rw[Etop,mul_zero,zero_div] at hc
  rw[hc] at d
  exact d

/-- Simultaneous rotation around the real y-axis preserves the *actual*
finite sum of weighted solid spherical harmonics, not an asserted addition
theorem. The proof uses the full adjacent-order flux telescoping. -/
theorem kernel_turnY (l:ℕ) (p q:Dir) (s:ℝ) :
   fullKernel (l+1) (turnY p s) (turnY q s) = fullKernel (l+1) p q := by
  have h := is_const_of_deriv_eq_zero
    (fun x => (fullKernel_yDerivative l p q x).differentiableAt)
    (fun x=> (fullKernel_yDerivative l p q x).deriv) s 0
  simpa only [turnY_zero] using h
end
end SphericalDesigns.Polar

import SphericalDesigns.RightInverse
import Mathlib.Analysis.Normed.Operator.NormedSpace
open scoped BigOperators
namespace SphericalDesigns.Construction
noncomputable section
variable {E:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- Invert the actual exterior block T, not its rounded truncation, from a
rounded preconditioner Q and one verified residual bound. Finite-dimensional
injectivity implies surjectivity; no spectral assumption about the middle
identity block is made. -/
theorem exterior_inverse (T Q:E→L[ℝ]E) {b ε:ℝ} (hq:‖Q‖≤b)
    (hE:‖1-Q*T‖≤ε) (hε:ε<1) :
    ∃ R:E→L[ℝ]E, T*R=1 ∧ R*T=1 ∧ ‖R‖≤b/(1-ε) ∧ ‖R-Q‖≤ε*(b/(1-ε)) :=by
  have lo (x:E) : (1-ε)*‖x‖≤b*‖T x‖:=by
    have sum : x=(1-Q*T) x+Q (T x):=by simp
    have h₁ := ((1-Q*T).le_opNorm x).trans (mul_le_mul_of_nonneg_right hE (norm_nonneg x))
    have h₂ := (Q.le_opNorm (T x)).trans (mul_le_mul_of_nonneg_right hq (norm_nonneg _))
    have h₃:=norm_add_le ((1-Q*T) x) (Q (T x))
    rw[←sum] at h₃; linarith
  have h0 (x:E) (hx:T x=0):x=0:=by
    have hh:=lo x;rw[hx,norm_zero,mul_zero] at hh
    exact norm_eq_zero.mp <| le_antisymm (nonpos_of_mul_nonpos_right hh (by linarith)) (norm_nonneg x)
  have hi:Function.Injective T.toLinearMap:=by
    intro x y h
    exact sub_eq_zero.mp (h0 _ (by rw[map_sub]; exact sub_eq_zero.mpr h))
  let U:=LinearEquiv.ofBijective T.toLinearMap ⟨hi,LinearMap.injective_iff_surjective.mp hi⟩
  let R:=U.symm.toLinearMap.toContinuousLinearMap
  have hR (x:E) : T (R x)=x:=U.apply_symm_apply x
  have hRT : T*R=1:=by ext x;exact hR x
  have hTR : R*T=1:=by ext x;exact U.symm_apply_apply x
  have bpos:0≤b:=(norm_nonneg Q).trans hq
  have epos:0≤ε:=(norm_nonneg _).trans hE
  have invpos:0<1-ε:=by linarith
  have bR:‖R‖≤b/(1-ε):=by
    apply R.opNorm_le_bound (div_nonneg bpos invpos.le)
    intro x
    have h:=lo (R x)
    rw[hR] at h
    calc ‖R x‖≤b*‖x‖/(1-ε):=(le_div_iff₀ invpos).mpr (by linarith)
         _=b/(1-ε)*‖x‖:=by ring
  refine ⟨R,hRT,hTR,bR,?_⟩
  have e:R-Q=(1-Q*T)*R:=by rw[sub_mul,one_mul,mul_assoc,hRT,mul_one]
  rw[e]
  exact (norm_mul_le _ _).trans (mul_le_mul hE bR (norm_nonneg _) epos)

/-- Corrected, untruncated inverse error of the Newton-refined endpoint
preconditioner Q−(QT₀−I)Q. -/
theorem refined_endpoint_error (T T₀ Q R:E→L[ℝ]E) {b ε η U:ℝ}
    (inv:T*R=1) (bQ:‖Q‖≤b) (bR:‖R‖≤U) (bU:b≤U)
    (hE:‖1-Q*T‖≤ε) (dT:‖T₀-T‖≤η) :
    ‖R-(Q-(Q*T₀-1)*Q)‖≤(ε^2+b*η)*U :=by
  have ep:0≤ε:=(norm_nonneg _).trans hE
  have bp:0≤b:=(norm_nonneg _).trans bQ
  have hp:0≤η:=(norm_nonneg _).trans dT
  have h₁:‖(1-Q*T)*((1-Q*T)*R)‖≤ε*(ε*U):=
    (norm_mul_le _ _).trans (mul_le_mul hE ((norm_mul_le _ _).trans
      (mul_le_mul hE bR (norm_nonneg _) ep)) (norm_nonneg _) ep)
  have h₂:‖Q*((T₀-T)*Q)‖≤b*(η*U):=
    (norm_mul_le _ _).trans (mul_le_mul bQ ((norm_mul_le _ _).trans
      (mul_le_mul dT (bQ.trans bU) (norm_nonneg _) hp)) (norm_nonneg _) bp)
  have e₁:(1-Q*T)*R=R-Q:=by rw[sub_mul,one_mul,mul_assoc,inv,mul_one]
  have e₂:R-(Q-(Q*T₀-1)*Q)=(1-Q*T)*((1-Q*T)*R)+Q*((T₀-T)*Q):=by
    rw[e₁,mul_sub,e₁]
    noncomm_ring
  rw[e₂]
  exact (norm_add_le _ _).trans (by linarith [h₁,h₂])

end
end SphericalDesigns.Construction

import SphericalDesigns.TrueThirdBounds
open Set MeasureTheory
open scoped Interval
namespace SphericalDesigns
noncomputable section

/-- Vector-valued Taylor, retaining the actual Hessian vector at the origin.
No assumption on the whole vector other than a bound on its third derivative. -/
theorem unit_third_remainder {E:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f g h k:ℝ→E) (B:ℝ)
    (d₁:∀s,HasDerivAt f (g s) s) (d₂:∀s,HasDerivAt g (h s) s) (d₃:∀s,HasDerivAt h (k s) s)
    (bd:∀s∈Icc (0:ℝ) 1,‖k s‖≤B) :
    ‖f 1-f 0-g 0-(1/2:ℝ) • h 0‖≤B/6:=by
  have step (s:ℝ)(hs:s∈Icc (0:ℝ) 1) : ‖g s-g 0-s • h 0‖≤(B/2)*s^2:=by
    have d:∀x:ℝ,HasDerivAt (fun x:ℝ=>s*x) s x:=fun x=>by simpa using (hasDerivAt_id x).const_mul s
    let g':=fun x:ℝ=>g (s*x)
    let h':=fun x:ℝ=>s • h (s*x)
    let k':=fun x:ℝ=>s • (s • k (s*x))
    have dg:∀x,HasDerivAt g' (h' x) x:=fun x=> (d₂ _).scomp x (d x)
    have dh:∀x,HasDerivAt h' (k' x) x:=fun x=> ((d₃ _).scomp x (d x)).const_smul s
    have a:=unit_taylor_remainder g' h' k' (s^2*B) dg dh (by
      intro x hx
      have hi:s*x∈Icc (0:ℝ) 1:=⟨mul_nonneg hs.1 hx.1,(mul_le_mul hs.2 hx.2 hx.1 zero_le_one).trans_eq (one_mul _)⟩
      change ‖s • (s • k (s*x))‖≤s^2*B
      rw[norm_smul,norm_smul,Real.norm_eq_abs,abs_of_nonneg hs.1]
      calc
        _ = s^2*‖k (s*x)‖:=by ring
        _ ≤ _:=mul_le_mul_of_nonneg_left (bd _ hi) (sq_nonneg s))
    simp only[g',h',mul_one,mul_zero] at a
    linarith only [a]
  have cg:Continuous g:=continuous_iff_continuousAt.mpr fun x=>(d₂ x).continuousAt
  have ci:Continuous (fun x:ℝ=>x • h 0):=continuous_id.smul continuous_const
  have id : (∫x:ℝ in 0..1, g x-g 0-x • h 0)= f 1-f 0-g 0-(1/2:ℝ) •h 0:=by
    rw[intervalIntegral.integral_sub ((cg.sub continuous_const).intervalIntegrable _ _) (ci.intervalIntegrable _ _),
      intervalIntegral.integral_sub (cg.intervalIntegrable _ _) (continuous_const.intervalIntegrable _ _),
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _=>d₁ x) (cg.intervalIntegrable _ _),
      intervalIntegral.integral_smul_const,integral_id]
    norm_num
  rw[←id]
  calc
    _ ≤ ∫x:ℝ in 0..1,(B/2)*x^2:=intervalIntegral.norm_integral_le_of_norm_le zero_le_one
       (Filter.Eventually.of_forall fun x hx=>step x ⟨hx.1.le,hx.2⟩)
       ((continuous_const.mul (continuous_id.pow 2)).intervalIntegrable _ _)
    _ = B/6:=by rw[intervalIntegral.integral_const_mul,integral_pow];ring

namespace Polar
theorem true_third_remainder (F:Frame)(t:ℕ)(x v:ℝ):
    ‖curveRows F t x v 1-curveRows F t x v 0-curveRowsD F t x v 0-
      (1/2:ℝ) • curveRowsDD F t x v 0‖≤ Real.sqrt 3/24*|v|^3:=by
  have u:=unit_third_remainder (curveRows F t x v) (curveRowsD F t x v)
    (curveRowsDD F t x v) (curveRowsDDD F t x v) _
    (fun s=>(curveRowsDerivs F t x v s).1) (fun s=>(curveRowsDerivs F t x v s).2)
    (curveRowsThirdD F t x v) (fun s _=>true_third_norm F t x v s)
  linarith
end Polar
end
end SphericalDesigns

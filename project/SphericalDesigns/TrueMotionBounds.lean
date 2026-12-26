import SphericalDesigns.GreatCircles
import SphericalDesigns.MotionTaylor
import Mathlib.Analysis.Calculus.FDeriv.WithLp
import Mathlib.Analysis.Calculus.Deriv.Prod
open scoped RealInnerProductSpace BigOperators
namespace SphericalDesigns.Polar
noncomputable section

abbrev FullIdx (t:ℕ):= Σ j:Fin t,HarmIdx (j.val+1)
abbrev FullRows (t:ℕ):=EuclideanSpace ℝ (FullIdx t)
def scaleL (t:ℕ) (s:ℝ):ℝ:=s/((t:ℝ)+1)
def scaleEig (d:ℕ):ℝ:=Real.sqrt ((d:ℝ)*(d+1))

def curveRows (F:Frame) (t:ℕ) (x v s:ℝ): FullRows t :=
  WithLp.toLp 2 fun i => F.harmCurve (i.1.val+1) i.2 (scaleL t v*s+x) / scaleEig (i.1.val+1)
def curveRowsD (F:Frame) (t:ℕ) (x v s:ℝ): FullRows t :=
  WithLp.toLp 2 fun i => deriv (F.harmCurve (i.1.val+1) i.2) (scaleL t v*s+x) *
    scaleL t v / scaleEig (i.1.val+1)
def curveRowsDD (F:Frame) (t:ℕ) (x v s:ℝ): FullRows t :=
  WithLp.toLp 2 fun i => deriv (deriv (F.harmCurve (i.1.val+1) i.2)) (scaleL t v*s+x) *
    (scaleL t v)^2 / scaleEig (i.1.val+1)

lemma euclid_deriv {ι:Type*} [Fintype ι] {f:ι→ℝ→ℝ} {g:ι→ℝ} {s:ℝ}
    (h:∀i,HasDerivAt (f i) (g i) s):
    HasDerivAt (fun r=> WithLp.toLp 2 (fun i=>f i r):ℝ→EuclideanSpace ℝ ι)
      (WithLp.toLp 2 g) s:=by
  have p:= hasDerivAt_pi.mpr h
  exact (PiLp.hasStrictFDerivAt_toLp (𝕜:=ℝ) (E:=fun _:ι=>ℝ) 2 _).hasFDerivAt.comp_hasDerivAt s p

lemma curveRowsDerivs (F:Frame) (t:ℕ) (x v s:ℝ):
    HasDerivAt (curveRows F t x v) (curveRowsD F t x v s) s ∧
    HasDerivAt (curveRowsD F t x v) (curveRowsDD F t x v s) s :=by
  have de : HasDerivAt (fun k=>scaleL t v*k+x) (scaleL t v) s:=by
    simpa using (((hasDerivAt_id s).const_mul (scaleL t v)).add_const x)
  constructor
  · apply euclid_deriv
    intro i
    exact ((((F.smooth_rval _ i.2).differentiable (by norm_num) _).hasDerivAt.comp s de).div_const _)
  · apply euclid_deriv
    intro i
    have h₁:ContDiff ℝ 1 (deriv (F.harmCurve (i.1.val+1) i.2)):= (F.smooth_rval _ _).deriv'
    convert ((((h₁.differentiable (by norm_num) _).hasDerivAt.comp s de).mul_const (scaleL t v)).div_const _) using 1
    ring

/-- Manuscript p.38's feature-space geodesic Hessian bound, proved from the
actual normalized harmonic feature map, uniformly over tangent frames and time. -/
theorem true_Hessian_norm (F:Frame) (t:ℕ) (x v s:ℝ):
    ‖curveRowsDD F t x v s‖≤Real.sqrt 3/4*v^2 :=by
  let a:=scaleL t v*s+x
  have agg : (∑ i:FullIdx t, (curveRowsDD F t x v s i)^2)=
      v^4 * (∑ j∈Finset.range t,(2*(j+1:ℝ)+1)*(3*(j+1)*(j+2)-2))/
        (8*((t:ℝ)+1)^4) :=by
    rw[Fintype.sum_sigma,Finset.mul_sum,Finset.sum_div,←Fin.sum_univ_eq_sum_range]
    apply Finset.sum_congr rfl
    intro j _
    have hLam:0<((j.val:ℝ)+1)*((j.val:ℝ)+2):=by positivity
    have hd:(scaleEig (j.val+1))^2=((j.val:ℝ)+1)*((j.val:ℝ)+2):=by
      unfold scaleEig;push_cast;rw[Real.sq_sqrt (by positivity)];ring
    change (∑ i:HarmIdx (j.val+1),
      ((deriv (deriv (F.harmCurve (j.val+1) i)) a)*scaleL t v^2/scaleEig (j.val+1))^2)=_
    simp only [div_pow,mul_pow,hd,←Finset.sum_div,←Finset.sum_mul,F.degreeHessian]
    unfold scaleL
    push_cast
    have hT:0<(t:ℝ)+1:=by positivity
    field_simp <;> ring
  have sqnorm: ‖curveRowsDD F t x v s‖^2 = (∑ i:FullIdx t,(curveRowsDD F t x v s i)^2):=by
    rw[EuclideanSpace.norm_sq_eq];simp
  rw[←sqnorm] at agg
  apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
  rw[agg,mul_pow,div_pow,Real.sq_sqrt (by norm_num)]
  have b:=mul_le_mul_of_nonneg_left (scaled_hessian_sum_bound t).le (by positivity : 0≤v^4)
  convert b using 1 <;> ring

/-- Unconditional, vector-valued one-node Taylor remainder on the spherical
exponential chart. All degrees and all orders included; in particular omission
of the m=0 coordinate is not used to obtain the constant. -/
theorem true_Taylor_node (F:Frame) (t:ℕ) (x v:ℝ):
    ‖curveRows F t x v 1-curveRows F t x v 0-curveRowsD F t x v 0‖ ≤ Real.sqrt 3/8*v^2 :=by
  have h:=unit_taylor_remainder (curveRows F t x v) (curveRowsD F t x v)
    (curveRowsDD F t x v) (Real.sqrt 3/4*v^2)
    (fun s=>(curveRowsDerivs F t x v s).1) (fun s=>(curveRowsDerivs F t x v s).2)
    (fun s _=> true_Hessian_norm F t x v s)
  linarith

end
end SphericalDesigns.Polar

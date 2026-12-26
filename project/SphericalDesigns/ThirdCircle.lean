import SphericalDesigns.ThirdKernel
import SphericalDesigns.TrueMotionBounds
open Polynomial Metric
open scoped RealInnerProductSpace BigOperators
namespace SphericalDesigns.Polar
noncomputable section

theorem mixed33_gram {d:Type*} [Fintype d] (f g h k:d→ℝ→ℝ)
  (d1:∀i s,HasDerivAt (f i) (g i s) s) (d2:∀i s,HasDerivAt (g i) (h i s) s)
  (d3:∀i s,HasDerivAt (h i) (k i s) s):
  mixed33 (fun s v=>∑i,f i s*f i v)=∑i,(k i 0)^2:=by
  have helper (s:ℝ):deriv (deriv (deriv (fun v=>∑i,f i s*f i v))) 0=∑i,f i s*k i 0:=by
    rw[show deriv (fun v=>∑i,f i s*f i v)=fun v=>∑i,f i s*g i v by
      funext v;exact (HasDerivAt.fun_sum fun i _=>(d1 i v).const_mul (f i s)).deriv]
    rw[show deriv (fun v=>∑i,f i s*g i v)=fun v=>∑i,f i s*h i v by
      funext v;exact (HasDerivAt.fun_sum fun i _=>(d2 i v).const_mul (f i s)).deriv]
    exact (HasDerivAt.fun_sum fun i _=>(d3 i 0).const_mul (f i s)).deriv
  unfold mixed33;simp only[helper]
  rw[show deriv (fun s=>∑i,f i s*k i 0)=fun s=>∑i,g i s*k i 0 by
    funext s;exact (HasDerivAt.fun_sum fun i _=>(d1 i s).mul_const (k i 0)).deriv]
  rw[show deriv (fun s=>∑i,g i s*k i 0)=fun s=>∑i,h i s*k i 0 by
    funext s;exact (HasDerivAt.fun_sum fun i _=>(d2 i s).mul_const (k i 0)).deriv]
  simpa only[sq] using (HasDerivAt.fun_sum (u:=Finset.univ) fun i _=>(d3 i 0).mul_const (k i 0)).deriv

lemma Frame.smooth_coord3 (F:Frame) (j:Fin 3) :
  ContDiff ℝ 3 (fun s=>coordinate j (F.circle s)):=by
  simp_rw[F.coord_circle];fun_prop

lemma Frame.smooth_fm3 (F:Frame) (l m:ℕ) :
    ContDiff ℝ 3 (fun s=>fm (pointDir (F.circle s)) l m true):=by
  change ContDiff ℝ 3 (fun s=>((coordinate 0 (F.circle s):ℂ)+Complex.I*(coordinate 1 (F.circle s):ℂ))^m*
      (legD m l).eval (coordinate 2 (F.circle s):ℂ))
  have hc (j:Fin 3): ContDiff ℝ 3 (fun s=>(coordinate j (F.circle s):ℂ)):=
    Complex.ofRealCLM.contDiff.comp (F.smooth_coord3 j)
  apply ContDiff.mul
  · apply ContDiff.pow; exact (hc 0).add (contDiff_const.mul (hc 1))
  · generalize legD m l = P
    induction P using Polynomial.induction_on' with
    | add P Q hp hq => simpa only [eval_add] using hp.add hq
    | monomial n c => simpa only [eval_monomial] using
         (contDiff_const (c:=c)).mul ((hc 2).pow n)

lemma Frame.smooth_rval3 (F:Frame) (l:ℕ) (i:HarmIdx l) :
    ContDiff ℝ 3 (fun s=>rval l (F.circle s) i):=by
  rcases i with ⟨⟩|⟨j,b⟩
  · exact contDiff_const.mul (Complex.reCLM.contDiff.comp (F.smooth_fm3 l 0))
  · cases b
    · exact contDiff_const.mul (Complex.reCLM.contDiff.comp (F.smooth_fm3 l (j+1)))
    · exact contDiff_const.mul (Complex.imCLM.contDiff.comp (F.smooth_fm3 l (j+1)))


/-- All directions, including the poles: an extra great-circle derivative
costs at most l at each degree. Established by the true sixfold differentiated
addition formula rather than a matrix sample or an unproved conjugation rule. -/
theorem Frame.degreeThird_le (F:Frame) (n:ℕ) (x:ℝ) :
  let l:=n+1
  (∑i:HarmIdx l,(deriv (deriv (deriv (F.harmCurve l i))) x)^2) ≤
   (l:ℝ)^2*((2*(l:ℝ)+1)*(l*(l+1))*(3*(l*(l+1))-2)/8) :=by
  let l:=n+1
  let f (i:HarmIdx l)(s:ℝ):=F.harmCurve l i (s+x)
  let g (i:HarmIdx l)(s:ℝ):=deriv (F.harmCurve l i) (s+x)
  let h (i:HarmIdx l)(s:ℝ):=deriv (deriv (F.harmCurve l i)) (s+x)
  let k (i:HarmIdx l)(s:ℝ):=deriv (deriv (deriv (F.harmCurve l i))) (s+x)
  have d₁ :∀i s,HasDerivAt (f i) (g i s) s:=by
    intro i s;apply HasDerivAt.comp_add_const
    exact ((F.smooth_rval3 l i).differentiable (by norm_num) _).hasDerivAt
  have d₂ :∀i s,HasDerivAt (g i) (h i s) s:=by
    intro i s;apply HasDerivAt.comp_add_const
    have h₂:ContDiff ℝ 2 (deriv (F.harmCurve l i)):=(F.smooth_rval3 l i).deriv'
    exact (h₂.differentiable (by norm_num) _).hasDerivAt
  have d₃ :∀i s,HasDerivAt (h i) (k i s) s:=by
    intro i s;apply HasDerivAt.comp_add_const
    have h₂:ContDiff ℝ 2 (deriv (F.harmCurve l i)):=(F.smooth_rval3 l i).deriv'
    have h₁:ContDiff ℝ 1 (deriv (deriv (F.harmCurve l i))):=h₂.deriv'
    exact (h₁.differentiable (by norm_num) _).hasDerivAt
  have kernel (s v:ℝ):(∑i,f i s*f i v)=(2*(l:ℝ)+1)*along (realLegendre l) (s-v):=by
    simp only[f,Frame.harmCurve];rw[realAddition]
    change _*(realLegendre l).eval ⟪F.atAmbient (s+x),F.atAmbient (v+x)⟫=_
    rw[F.inner_at,show s+x-(v+x)=s-v by ring];rfl
  have eq:=mixed33_gram f g h k d₁ d₂ d₃
  simp_rw[kernel] at eq
  simpa only [eq,k,zero_add] using (kernel_third_bounded l)
end
end SphericalDesigns.Polar

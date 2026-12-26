import SphericalDesigns.RealAddition
open Polynomial Metric
open scoped RealInnerProductSpace BigOperators
namespace SphericalDesigns.Polar
noncomputable section

/-- An actual oriented orthonormal two-frame in ambient Euclidean three-space. -/
structure Frame where
  a : Sphere2
  b : Sphere2
  perp : ⟪a.val,b.val⟫=0

def Frame.atAmbient (F:Frame) (s:ℝ) : Ambient := Real.cos s • F.a.val + Real.sin s • F.b.val
lemma Frame.inner_at (F:Frame) (s v:ℝ) : ⟪F.atAmbient s,F.atAmbient v⟫= Real.cos (s-v) :=by
  simp only [Frame.atAmbient,inner_add_left,inner_add_right,real_inner_smul_left,
    real_inner_smul_right, F.perp,real_inner_self_eq_norm_sq,
    real_inner_comm F.a.val F.b.val,mem_sphere_zero_iff_norm.mp F.a.property,
    mem_sphere_zero_iff_norm.mp F.b.property,Real.cos_sub]
  ring

def Frame.circle (F:Frame) (s:ℝ) : Sphere2 :=⟨F.atAmbient s,by
  rw[mem_sphere_zero_iff_norm]
  have h:=F.inner_at s s
  rw[real_inner_self_eq_norm_sq,sub_self,Real.cos_zero] at h
  nlinarith [norm_nonneg (F.atAmbient s)]⟩

lemma Frame.coord_circle (F:Frame) (s:ℝ) (j:Fin 3) :
  coordinate j (F.circle s)=Real.cos s*coordinate j F.a+Real.sin s*coordinate j F.b:=rfl

lemma Frame.smooth_coord (F:Frame) (j:Fin 3) :
  ContDiff ℝ 2 (fun s=>coordinate j (F.circle s)):=by
  simp_rw[F.coord_circle];fun_prop

lemma Frame.smooth_fm (F:Frame) (l m:ℕ) :
    ContDiff ℝ 2 (fun s=>fm (pointDir (F.circle s)) l m true):=by
  change ContDiff ℝ 2 (fun s=>((coordinate 0 (F.circle s):ℂ)+Complex.I*(coordinate 1 (F.circle s):ℂ))^m*
      (legD m l).eval (coordinate 2 (F.circle s):ℂ))
  have hc (j:Fin 3): ContDiff ℝ 2 (fun s=>(coordinate j (F.circle s):ℂ)):=
    Complex.ofRealCLM.contDiff.comp (F.smooth_coord j)
  apply ContDiff.mul
  · apply ContDiff.pow; exact (hc 0).add (contDiff_const.mul (hc 1))
  · generalize legD m l = P
    induction P using Polynomial.induction_on' with
    | add P Q hp hq => simpa only [eval_add] using hp.add hq
    | monomial n c => simpa only [eval_monomial] using
         (contDiff_const (c:=c)).mul ((hc 2).pow n)

lemma Frame.smooth_rval (F:Frame) (l:ℕ) (i:HarmIdx l) :
    ContDiff ℝ 2 (fun s=>rval l (F.circle s) i):=by
  rcases i with ⟨⟩|⟨j,b⟩
  · exact contDiff_const.mul (Complex.reCLM.contDiff.comp (F.smooth_fm l 0))
  · cases b
    · exact contDiff_const.mul (Complex.reCLM.contDiff.comp (F.smooth_fm l (j+1)))
    · exact contDiff_const.mul (Complex.imCLM.contDiff.comp (F.smooth_fm l (j+1)))

noncomputable def Frame.harmCurve (F:Frame) (l:ℕ) (i:HarmIdx l) (s:ℝ) : ℝ:=rval l (F.circle s) i

lemma Frame.degreeHessian (F:Frame) (n:ℕ) (x:ℝ) :
  let l:=n+1
  (∑ i:HarmIdx l, (deriv (deriv (F.harmCurve l i)) x)^2)=
    (2*(l:ℝ)+1)*(l*(l+1))*(3*(l*(l+1))-2)/8 :=by
  let l:=n+1
  let e := Fintype.equivFin (HarmIdx l)
  let f (i:Fin (Fintype.card (HarmIdx l))) (s:ℝ):= F.harmCurve l (e.symm i) (s+x)
  let g (i:Fin (Fintype.card (HarmIdx l))) (s:ℝ):= deriv (F.harmCurve l (e.symm i)) (s+x)
  let h (i:Fin (Fintype.card (HarmIdx l))) (s:ℝ):= deriv (deriv (F.harmCurve l (e.symm i))) (s+x)
  have d₁ :∀ i s,HasDerivAt (f i) (g i s) s:=by
    intro i s
    apply HasDerivAt.comp_add_const
    exact ((F.smooth_rval l (e.symm i)).differentiable (by norm_num) _).hasDerivAt
  have d₂ :∀ i s,HasDerivAt (g i) (h i s) s:=by
    intro i s
    apply HasDerivAt.comp_add_const
    have hh : ContDiff ℝ 1 (deriv (F.harmCurve l (e.symm i))):=
      (F.smooth_rval l (e.symm i)).deriv'
    exact (hh.differentiable (by norm_num) _).hasDerivAt
  have kernel (s v:ℝ) : (∑ i,f i s*f i v)=(2*(l:ℝ)+1)*along (realLegendre l) (s-v):=by
    simp only [f,Frame.harmCurve]
    rw[e.symm.sum_comp (fun i=>rval l (F.circle (s+x)) i*rval l (F.circle (v+x)) i)]
    rw[realAddition]
    change _*(realLegendre l).eval ⟪F.atAmbient (s+x),F.atAmbient (v+x)⟫=_
    rw[F.inner_at,show s+x-(v+x)=s-v by ring];rfl
  have result:=degree_hessian_of_addition f g h d₁ d₂ kernel
  dsimp [h] at result
  simp only [zero_add] at result
  rw[e.symm.sum_comp (fun i=>(deriv (deriv (F.harmCurve l i)) x)^2)] at result
  exact result

end
end SphericalDesigns.Polar

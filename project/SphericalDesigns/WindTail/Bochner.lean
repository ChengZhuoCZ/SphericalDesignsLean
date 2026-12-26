import SphericalDesigns.WindTail.Actual
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
namespace SphericalDesigns.Mask.Tail
open Real MeasureTheory
open scoped Interval
noncomputable section
set_option maxHeartbeats 1000000
def connectionBoundary(m:ℝ)(f v:ℝ→ℝ)(t:ℝ):ℝ:=
 cos t*(v t)^2-2*m^2*(f t*v t)/sin t+m^2*(cos t*(f t)^2)/(sin t)^2
theorem boundary_deriv {m t w:ℝ}{f v:ℝ→ℝ}
 (D:HasDerivAt f (v t) t)(V:HasDerivAt v w t)(s:sin t≠0):
 let e:=m/sin t*(v t-cos t/sin t*f t)
 let h:=cos t/sin t*v t-m^2/(sin t)^2*f t
 HasDerivAt (connectionBoundary m f v)
 (sin t*((w+h)^2-(w^2+2*e^2+h^2)-((v t)^2+(m*f t/sin t)^2))) t:=by
 let A:= (hasDerivAt_cos t).mul (V.pow 2)
 let B:=(((D.mul V).const_mul (2*m^2)).div (hasDerivAt_sin t) s)
 let C:=((((hasDerivAt_cos t).mul (D.pow 2)).const_mul (m^2)).div ((hasDerivAt_sin t).pow 2) (pow_ne_zero 2 s))
 convert (A.sub B).add C using 1 <;> first | rfl | (simp only [Pi.pow_apply,Pi.mul_apply];field_simp <;> ring)
/-- Integrated Bochner identity with the zonal poles explicitly removed.
The jet hypotheses are precisely f=sin² g, dθ f=sin h and dθ² f=w; they
hold for every finite original nonzero order m≥2. -/
theorem polar_bochner {m:ℝ}(g h w:ℝ→ℝ)(G:Continuous g)(H:Continuous h)(W:Continuous w)
 (df:∀t,0<t→t<π→HasDerivAt (fun z=>(sin z)^2*g z) (sin t*h t) t)
 (dv:∀t,0<t→t<π→HasDerivAt (fun z=>(sin z)*h z) (w t) t):
 (∫t in 0..π, sin t*((w t)^2+2*(m*(h t-cos t*g t))^2+(cos t*h t-m^2*g t)^2+
   (sin t)^2*((h t)^2+(m*g t)^2)))=
 (∫t in 0..π, sin t*(w t+cos t*h t-m^2*g t)^2):=by
 let bd:=fun t=>(sin t)^2*(cos t*(h t)^2-2*m^2*(g t)*(h t)+m^2*cos t*(g t)^2)
 let total:= fun t=> sin t*(w t+cos t*h t-m^2*g t)^2
 let sumd:=fun t=> sin t*((w t)^2+2*(m*(h t-cos t*g t))^2+(cos t*h t-m^2*g t)^2+(sin t)^2*((h t)^2+(m*g t)^2))
 have parts :bd=connectionBoundary m (fun z=>(sin z)^2*g z) (fun z=>sin z*h z):=by
  funext t
  dsimp[bd,connectionBoundary]
  by_cases n:sin t=0
  · simp[n]
  · field_simp <;> ring
 have ders(t)(inT:t∈Set.Ioo (0:ℝ) π):HasDerivAt bd (total t-sumd t) t:=by
  obtain ⟨lo,hi⟩:=inT
  have n:sin t≠0:=(sin_pos_of_pos_of_lt_pi lo hi).ne'
  rw[parts]
  convert boundary_deriv (m:=m) (df t lo hi) (dv t lo hi) n using 1
  dsimp[total,sumd];field_simp <;> ring
 have bc:Continuous bd:=by dsimp[bd];fun_prop
 have tc:Continuous total:=by dsimp[total];fun_prop
 have sc:Continuous sumd:=by dsimp[sumd];fun_prop
 have eq:=intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le pi_pos.le bc.continuousOn ders ((tc.sub sc).intervalIntegrable _ _)
 rw[intervalIntegral.integral_sub (tc.intervalIntegrable _ _) (sc.intervalIntegrable _ _)] at eq
 simp only [bd,sin_zero,sin_pi,zero_pow (by decide:2≠0),zero_mul,sub_zero] at eq
 exact (sub_eq_zero.mp eq).symm
#print axioms polar_bochner
end
end SphericalDesigns.Mask.Tail

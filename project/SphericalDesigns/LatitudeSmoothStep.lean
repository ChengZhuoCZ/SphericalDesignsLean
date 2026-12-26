import SphericalDesigns.FourierInverse
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
namespace SphericalDesigns.Construction.Latitude
open Real Set MeasureTheory
noncomputable section
def ppow (k:ℕ)(x:ℝ):ℝ:=(max x 0)^k
private lemma ppow_deriv (k:ℕ)(x:ℝ):
    HasDerivAt (ppow (k+2)) (((k+2:ℕ):ℝ)*ppow (k+1) x) x:=by
  have plus (p:ℕ){z:ℝ}(hz:0≤z):ppow p z=z^p:=by simp[ppow,max_eq_left hz]
  have minus (p:ℕ){z:ℝ}(hz:z≤0)(pos:0<p):ppow p z=0:=by simp[ppow,max_eq_right hz,ne_of_gt pos]
  rcases lt_trichotomy x 0 with neg|rfl|pos
  · rw[minus (k+1) neg.le (by omega),mul_zero]
    apply (hasDerivAt_const x (0:ℝ)).congr_of_eventuallyEq
    filter_upwards [gt_mem_nhds neg] with u hu;exact minus _ hu.le (by omega)
  · simp only[plus _ (le_refl (0:ℝ)),zero_pow (by omega:k+1≠0),mul_zero]
    have a:HasDerivWithinAt (ppow (k+2)) 0 (Iic 0) 0:=by
      apply (hasDerivWithinAt_const 0 (Iic 0) 0).congr (fun z hz=>minus (k+2) hz (by omega)) (minus _ (le_refl 0) (by omega))
    have b:HasDerivWithinAt (ppow (k+2)) 0 (Ici 0) 0:=by
      have v:=((hasDerivAt_id (0:ℝ)).pow (k+2)).hasDerivWithinAt (s:=Ici (0:ℝ))
      simp only[id_eq,show k+2-1=k+1 by omega,zero_pow (by omega:k+1≠0),mul_zero,zero_mul] at v
      exact v.congr (fun z hz=>plus _ hz) (plus _ (le_refl 0))
    have u:=a.union b
    simpa only[Iic_union_Ici,hasDerivWithinAt_univ] using u
  · rw[plus _ pos.le]
    have d:=((hasDerivAt_id x).pow (k+2))
    simp only[id_eq,show k+2-1=k+1 by omega,mul_one] at d
    apply d.congr_of_eventuallyEq;filter_upwards [lt_mem_nhds pos] with u hu;exact plus _ hu.le

theorem ppow_smooth (n k:ℕ)(h:n<k):ContDiff ℝ n (ppow k):=by
  induction n generalizing k with
  | zero => apply contDiff_zero.2;unfold ppow;fun_prop
  | succ n ih =>
    obtain ⟨s,rfl⟩:∃s,k=s+2:=⟨k-2,by omega⟩
    rw[show ((n+1:ℕ):WithTop ℕ∞)=(n:WithTop ℕ∞)+1 by simp,contDiff_succ_iff_deriv]
    refine ⟨(fun x=>(ppow_deriv s x).differentiableAt),by simp,?_⟩
    rw[show deriv (ppow (s+2))=(fun x=>((s+2:ℕ):ℝ)*ppow (s+1) x) from funext (fun x=>(ppow_deriv s x).deriv)]
    exact contDiff_const.mul (ih _ (by omega))

/-- Beta(12,12) CDF prefix: 23!/(11!)² times the primitive of x¹¹(1−x)¹¹,
with the 12-fold zero at 0 factored out. All coefficients are integers. -/
def Q (x:ℝ):ℝ:=1352078-13728792*x+63740820*x^2-178474296*x^3+334639305*x^4-440936496*x^5+
             416440024*x^6-281801520*x^7+133855722*x^8-42493880*x^9+8112468*x^10-705432*x^11
def pref (x:ℝ):ℝ:=x^12*Q x
lemma complement (x:ℝ):pref x+pref (1-x)=1:=by unfold pref Q;ring
def step (x:ℝ):ℝ:=ppow 12 x*Q x+ppow 12 (x-1)*Q (1-x)
lemma step_before {x:ℝ}(h:x≤0):step x=0:=by simp[step,ppow,max_eq_right h,max_eq_right (by linarith:x-1≤0)]
lemma step_middle {x:ℝ}(l:0≤x)(h:x≤1):step x=pref x:=by
  simp[step,ppow,max_eq_left l,max_eq_right (by linarith:x-1≤0),pref]
lemma step_after {x:ℝ}(h:1≤x):step x=1:=by
  rw[step,ppow,ppow,max_eq_left (by linarith :0≤x),max_eq_left (by linarith :0≤x-1)]
  have e:(x-1)^12=(1-x)^12:=by ring
  rw[e];exact complement x
theorem smooth_step:ContDiff ℝ 11 step:=by
  have p:ContDiff ℝ 11 (ppow 12):=ppow_smooth 11 12 (by decide)
  have q:ContDiff ℝ 11 Q:=by unfold Q;fun_prop
  have a:ContDiff ℝ 11 (fun x:ℝ=>x-1):=by fun_prop
  have b:ContDiff ℝ 11 (fun x:ℝ=>1-x):=by fun_prop
  exact (p.mul q).add ((p.comp a).mul (q.comp b))
end
end SphericalDesigns.Construction.Latitude

import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Tactic
namespace SphericalDesigns.Construction.PolarSinc
open Complex Real Metric Set Filter
open scoped Topology ContDiff
noncomputable section
set_option maxHeartbeats 1000000
def cutoffB:ContDiffBump (1/2:ℝ):=⟨14/25,3/5,by norm_num,by norm_num⟩
def clipped(x:ℝ):ℝ:=1/2+cutoffB x*(x-1/2)
theorem clip_smooth:ContDiff ℝ ∞ clipped:=contDiff_const.add (cutoffB.contDiff.mul (contDiff_id.sub contDiff_const))
theorem clip_range(x:ℝ): -(1/10)≤clipped x ∧ clipped x≤11/10:=by
 by_cases p:3/5≤dist x (1/2:ℝ)
 · rw[clipped,cutoffB.zero_of_le_dist p];norm_num
 · have h:|x-1/2|<3/5:=by simpa only[Real.dist_eq] using lt_of_not_ge p
   have n:=abs_of_nonneg (cutoffB.nonneg' x)
   have u:=mul_le_mul (cutoffB.le_one (x:=x)) h.le (abs_nonneg _) zero_le_one
   rw[←n,←abs_mul,one_mul] at u
   unfold clipped;obtain ⟨a,b⟩:=abs_le.mp u;constructor <;>linarith
theorem clip_local {x:ℝ}(xl: -(1/20)≤x)(xu:x≤21/20):clipped =ᶠ[𝓝 x] id:=by
 have lt:x∈ball (1/2:ℝ) cutoffB.rIn:=by rw[mem_ball,Real.dist_eq];change |x-1/2|<14/25;rw[abs_lt];constructor <;>linarith
 filter_upwards [cutoffB.eventuallyEq_one_of_mem_ball lt] with y h
 change cutoffB y=1 at h
 simp[clipped,h]
theorem analytic_real_jets (n:ℕ){f:ℂ→ℂ}{t:ℝ}(hf:AnalyticAt ℂ f (t:ℂ)):
 iteratedDeriv n (fun x:ℝ=>f (x:ℂ)) t=iteratedDeriv n f (t:ℂ):=by
 induction n generalizing t with
 | zero=>simp
 | succ n h=>
   have localA:∀ᶠ x:ℝ in 𝓝 t,AnalyticAt ℂ f (x:ℂ):=(Complex.continuous_ofReal.tendsto t).eventually hf.eventually_analyticAt
   have eq:iteratedDeriv n (fun x:ℝ=>f (x:ℂ)) =ᶠ[𝓝 t] (fun x:ℝ=>iteratedDeriv n f (x:ℂ)):=localA.mono (fun _ h'=>h h')
   have analytic(k:ℕ):AnalyticAt ℂ (iteratedDeriv k f) (t:ℂ):=by
     induction k with
     | zero=>simpa using hf
     | succ k h=>rw[iteratedDeriv_succ];exact h.deriv
   simp only[iteratedDeriv_succ]
   exact eq.deriv_eq.trans ((analytic n).differentiableAt.hasDerivAt.comp_ofReal.deriv)
def clippedTrace(f:ℂ→ℂ)(x:ℝ):ℂ:=f (clipped x:ℂ)
theorem clipped_smooth {f:ℂ→ℂ}(h:∀x:ℝ,-(1/10)≤x→x≤11/10→AnalyticAt ℂ f (x:ℂ)):
 ContDiff ℝ ∞ (clippedTrace f):=by
 rw[contDiff_iff_contDiffAt];intro x
 have hf:=h (clipped x) (clip_range x).1 (clip_range x).2
 exact (hf.restrictScalars (𝕜:=ℝ)).contDiffAt.comp x (Complex.ofRealCLM.contDiff.contDiffAt.comp x clip_smooth.contDiffAt)
theorem clipped_jets {f:ℂ→ℂ}{t:ℝ}(h:AnalyticAt ℂ f (t:ℂ))(tl: -(1/20)≤t)(tu:t≤21/20)(n:ℕ):
 iteratedDeriv n (clippedTrace f) t=iteratedDeriv n f (t:ℂ):=by
 have e:clippedTrace f =ᶠ[𝓝 t] (fun x:ℝ=>f (x:ℂ)):= (clip_local tl tu).mono (fun x hx=>by simp only[clippedTrace,hx,id_eq])
 exact (e.iteratedDeriv_eq n).trans (analytic_real_jets n h)
#print axioms clipped_jets
end
end SphericalDesigns.Construction.PolarSinc

import SphericalDesigns.WindTail.PoleSites
import Mathlib.Data.Finset.Max
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory
open scoped Interval
noncomputable section
set_option maxHeartbeats 900000
/-- Sum over actual ordered disjoint unit intervals, with gaps permitted. -/
theorem disjoint_unit {f:ℝ→ℝ}(fc:Continuous f)(fn:∀u,0≤f u)(s:Finset ℕ)
 (y:ℕ→ℝ)(sep:∀i∈s,∀j∈s,i<j→y i+1≤y j){a b:ℝ}(ab:a≤b)
 (inside:∀j∈s,a≤y j ∧ y j+1≤b):
 (∑j∈s,∫z in (y j)..(y j+1),f z)≤∫z in a..b,f z:=by
 classical
 induction s using Finset.induction_on_max generalizing b with
 | h0 => simpa using intervalIntegral.integral_nonneg_of_forall (μ:=volume) ab fn
 | step j s old ih =>
    have nj:j∉s:=fun h=>lt_irrefl _ (old j h)
    have cur:=inside j (mem_insert_self ..)
    have inn(i)(hi:i∈s):i∈insert j s:=mem_insert_of_mem hi
    have oldsep:=fun i hi k hk hik=>sep i (inn i hi) k (inn k hk) hik
    have hi:=ih oldsep cur.1 (fun i hi=> ⟨(inside i (inn i hi)).1,sep i (inn i hi) j (mem_insert_self ..) (old i hi)⟩)
    rw[sum_insert nj]
    have sn:=intervalIntegral.integral_add_adjacent_intervals (fc.intervalIntegrable (μ:=volume) a (y j)) (fc.intervalIntegrable _ (y j+1))
    have full:=intervalIntegral.integral_mono_interval (le_refl a) (by linarith only[cur.1]:a≤y j+1) cur.2 (Filter.Eventually.of_forall fn) (fc.intervalIntegrable (μ:=volume) a b)
    linarith only[hi,sn,full]
/-- Sum of the actual point evaluations, with the cell weight checked on
each matching midpoint cell rather than on an unrelated representative. -/
theorem sum_weighted_samples {f d w:ℝ→ℝ}(D:∀z,HasDerivAt f (d z) z)(dc:Continuous d)(wc:Continuous w)
 (wn:∀z,0≤w z)(s:Finset ℕ)(y:ℕ→ℝ)(sep:∀i∈s,∀j∈s,i<j→y i+1≤y j)
 {a b:ℝ}(ab:a≤b)(inside:∀j∈s,a≤y j-1/2 ∧ y j+1/2≤b)
 (ratio:∀j∈s,∀z∈Icc (y j-1/2) (y j+1/2),w (y j)≤101/100*w z):
 (∑j∈s,w (y j)*(f (y j))^2)≤202/100*∫z in a..b,w z*((f z)^2+(d z)^2):=by
 let E:=fun z=>w z*((f z)^2+(d z)^2)
 have fc:Continuous f:=continuous_iff_continuousAt.mpr fun z=>(D z).continuousAt
 have ec:Continuous E:=by dsimp[E];fun_prop
 have en(z):0≤E z:=mul_nonneg (wn _) (by positivity)
 have id(j:ℕ): y j-1/2+1=y j+1/2:=by ring
 have su:=disjoint_unit ec en s (fun j=>y j-1/2)
   (fun i hi j hj hij=>by linarith only[sep i hi j hj hij]) ab
   (fun j hj=>⟨(inside j hj).1,by dsimp;linarith only[(inside j hj).2]⟩)
 apply le_trans (Finset.sum_le_sum (fun j hj=>
   weighted_unit D dc wc (a:=y j-1/2) (t:=y j)
    ⟨by linarith,by linarith⟩ (wn _) (fun z hz=>ratio j hj z (by rwa[←id] )))) _
 rw[←mul_sum]
 exact mul_le_mul_of_nonneg_left su (by norm_num)
#print axioms sum_weighted_samples
end
end SphericalDesigns.Mask.Tail

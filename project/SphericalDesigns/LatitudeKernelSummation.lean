import SphericalDesigns.LatitudeKernelDecay
import Mathlib.Analysis.PSeries
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset Filter
noncomputable section
set_option maxHeartbeats 1200000
theorem integer_kernel_budget (c:ℤ→ℂ){A M:ℝ}(hm:0≤M)
    (zerob:∀l,‖c l‖≤A)(strong:∀l:ℤ,l≠0→‖c l‖≤M/|(l:ℝ)|^12):
    Summable (fun l:ℤ=>‖c l‖) ∧ (∑'l:ℤ,‖c l‖)≤255*A+2*M/(11*124^11):=by
  let f:=fun l:ℤ=>‖c l‖
  have hs:Summable f:=by
    apply Summable.of_norm_bounded_eventually ((Real.summable_one_div_int_pow.mpr (by decide:1<12)).mul_left M)
    filter_upwards [show ∀ᶠ l:ℤ in cofinite,l≠0 from (Set.finite_singleton 0).compl_mem_cofinite] with l hl
    simpa only[f,Real.norm_of_nonneg (norm_nonneg _),mul_one_div,Even.pow_abs (by decide:Even 12)] using strong l hl
  let p:=fun k:ℕ=>f k
  let q:=fun k:ℕ=>f (-(k+1:ℤ))
  have hp:Summable p:=hs.comp_injective Nat.cast_injective
  have hq:Summable q:=hs.comp_injective (show Function.Injective (fun k:ℕ=>-(k+1:ℤ)) from (by intro i j h;apply Nat.cast_injective (R:=ℤ);exact add_right_cancel (neg_inj.mp h)))
  have split:(∑'l:ℤ,f l)=(∑'k:ℕ,p k)+(∑'k:ℕ,q k):=by
    rw[←tsum_nat_add_neg_add_one hs, (by rfl : (fun k:ℕ=>f (↑k)+f (-(↑k+1)))=fun k=>p k+q k)];exact hp.tsum_add hq
  have fd1:(∑k∈range 128,p k)≤128*A:=by
    apply (sum_le_sum (fun (k:ℕ) (_:k∈range 128)=>zerob (k:ℤ))).trans_eq; simp
  have fd2:(∑k∈range 127,q k)≤127*A:=by
    apply (sum_le_sum (fun (k:ℕ) (_:k∈range 127)=>zerob (-(k+1:ℤ)))).trans_eq; simp
  have t1:(∑'k:ℕ,p (k+128))≤M/(11*(127:ℝ)^11):=by
    have h:=coefficient_tail (fun i:ℕ=>c (i:ℤ)) M 127 (by decide) hm (fun k=>by
      have D:=strong ((127+k+1:ℕ):ℤ) (by omega)
      push_cast at D;rw[abs_of_nonneg (by positivity)] at D;simpa only[mul_one_div] using D)
    convert h using 2 <;>first | (funext k;change ‖c _‖=‖c _‖;congr 2;omega) | norm_num
  have t2:(∑'k:ℕ,q (k+127))≤M/(11*(127:ℝ)^11):=by
    have h:=coefficient_tail (fun i:ℕ=>c (-(i:ℤ))) M 127 (by decide) hm (fun k=>by
      have D:=strong (-((127+k+1:ℕ):ℤ)) (by omega)
      push_cast at D;rw[abs_neg,abs_of_nonneg (by positivity)] at D;simpa only[mul_one_div] using D)
    convert h using 2 <;>first | (funext k;change ‖c _‖=‖c _‖;congr 2;push_cast;ring) | norm_num
  have pm:=hp.sum_add_tsum_nat_add 128;have qm:=hq.sum_add_tsum_nat_add 127
  refine ⟨hs,?_⟩;change (∑'l:ℤ,f l)≤_;rw[split,←pm,←qm]
  linarith only[fd1,fd2,t1,t2,hm]
/-- Absolute Fourier mass of the actual manuscript multiplier, including both
negative/positive tails and the zero mode. The 255 retained modes are counted
exactly once; the conservative cutoff 124 remains valid at J=125. -/
theorem physical_l1 (s:Bool)(n:ℕ){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)):
    Summable (fun l:ℤ=>‖actualCoefficient s n a l‖) ∧
    (∑'l:ℤ,‖actualCoefficient s n a l‖) ≤ (Beta.Ahat (n+1):ℝ):=by
  have h:=physical_bounds s n a0 a1 dd
  have p:0≤(Beta.Mhat (n+1):ℝ):=by
    have k:=(h 1).2 (by decide)
    simpa using (norm_nonneg _).trans k
  have v:=integer_kernel_budget (actualCoefficient s n a) p (fun l=>(h l).1) (fun l=>(h l).2)
  refine ⟨v.1,v.2.trans_eq ?_⟩
  unfold Beta.Ahat;push_cast;ring
end
end SphericalDesigns.Construction.Latitude.Kernel

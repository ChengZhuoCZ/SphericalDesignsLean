import SphericalDesigns.Direct954.Deterministic
import SphericalDesigns.LatitudeExteriorTailNumber
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Complex Real Finset
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 8000
def core (r c:Bool)(k:ℤ):ℂ:=(center (k+125).toNat r c:ℂ)/(2:ℂ)^48
def genuine(r c:Bool):ℤ→ℂ:=Operator.physCoeff (exteriorActual r c (Operator.realRatio 4))
theorem retained_bound(r c:Bool)(k:ℤ)(kr:k∈retained 125):
 ‖core r c k-genuine r c k‖≤2/2^48:=by
 have h:=mem_Ico.mp kr
 have nlt:(k+125).toNat<250:=by omega
 let n:Fin 250:=⟨(k+125).toNat,nlt⟩
 have kn:(n:ℤ)-125=k:=by dsimp[n];omega
 have y:=all_exterior n r c;rw[kn] at y
 have pars:=Operator.true_parameters (4:Fin 50)
 have phys:=physical_scalar r c pars.1 (show Operator.realRatio 4 < π by linarith [Real.pi_gt_three,pars.2.1]) k
 have yz:|coefficient r c (Operator.realRatio 4) k-(center n r c:ℝ)/2^48|≤2/2^48:=by simpa only[phys,Complex.ofReal_re] using y
 unfold core genuine;rw[phys]
 rw[show ((center (k+125).toNat r c:ℤ):ℂ)/(2:ℂ)^48 =
  (((center n r c:ℝ)/(2:ℝ)^48:ℝ):ℂ) by push_cast;rfl,←Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs,abs_sub_comm]
 exact yz
/-- No DFT alias penalty: the 250 accepted symbols are compared directly to
the genuinely infinite physical convolution, for *every* bounded input. -/
theorem all_frequencies (r c:Bool){B:ℝ}(x:ℤ→ℂ)(hx:∀k,‖x k‖≤B):
 ‖(∑'k:ℤ,genuine r c k*x k)-∑k∈retained 125,core r c k*x k‖ ≤ (21/100000000:ℝ)*B:=by
 have b0:0≤B:=(norm_nonneg _).trans (hx 0)
 have dc(k:ℤ)(nk:k≠0):‖genuine r c k‖≤120000000000000000/|(k:ℝ)|^12:=by
  unfold genuine Operator.physCoeff
  have d:=Operator.genuine_decay r c (4:Fin 50) (-k) (neg_ne_zero.mpr nk)
  simp only[Int.cast_neg,abs_neg] at d
  exact d.trans (div_le_div_of_nonneg_right Operator.crudeM (by positivity))
 have h:=Operator.absolute dc
 have ff:=far_sum h 124 (by decide) (by norm_num) dc
 have cut:∀k:ℤ,k∉retained 125→(124:ℤ) < |k|:=by
  intro k hk;by_contra! h';have b:=abs_le.mp h';exact hk (mem_Ico.mpr ⟨by omega,by omega⟩)
 have half:(∑k∈retained 125,‖core r c k-genuine r c k‖)≤250*(2/2^48):=calc
  _ ≤ ∑k∈retained 125,(2/2^48:ℝ):=sum_le_sum (fun k hk=>retained_bound r c k hk)
  _ = _:=by rw[sum_const,show (retained 125).card=250 by decide,nsmul_eq_mul];norm_num
 apply (truncate_general (retained 125) 124 cut hx h ff.1).trans
 exact mul_le_mul_of_nonneg_right ((add_le_add ff.2 half).trans (by norm_num)) b0
#print axioms all_frequencies
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954

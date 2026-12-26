import SphericalDesigns.PolarDecayArithmetic
import SphericalDesigns.PolarPairDiskHolomorphic
import SphericalDesigns.PolarSmoothClip
namespace SphericalDesigns.Construction.PolarSinc
open Complex Real Metric Set Finset Latitude.Kernel
open scoped Topology
noncomputable section
set_option maxHeartbeats 1400000
lemma real_pair_analytic(s:Bool){L H a:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100)
 (ap:0≤a)(au:a≤106/100){t:ℝ}(tl: -(1/10)≤t)(tu:t≤11/10):
 AnalyticAt ℂ (pairG s L H a) (t:ℂ):=by
 let U:Set ℂ:={z | ‖(a:ℂ)*z‖ <181/100} ∩ {z | ‖(a:ℂ)*(z-1)‖ <181/100}
 have ou:IsOpen U:=IsOpen.inter (isOpen_lt (continuous_const.mul continuous_id).norm continuous_const)
    (isOpen_lt (continuous_const.mul (continuous_id.sub continuous_const)).norm continuous_const)
 have h(z:ℝ)(b:|z|≤11/10):‖(a:ℂ)*(z:ℂ)‖<181/100:=by
   rw[norm_mul,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg ap]
   exact (mul_le_mul au b (abs_nonneg _) (by norm_num)).trans_lt (by norm_num)
 have tm:(t:ℂ)∈U:=⟨h t (abs_le.mpr ⟨by linarith,tu⟩),
   by simpa only[Complex.ofReal_sub,Complex.ofReal_one] using h (t-1) (abs_le.mpr ⟨by linarith,by linarith⟩)⟩
 exact (show DifferentiableOn ℂ (pairG s L H a) U from fun z hz=>(local_pair_diff s lo (by linarith) hu hz.1 hz.2).differentiableWithinAt).analyticAt (ou.mem_nhds tm)
def polarJets(s:Bool)(L H a:ℝ):Jets:=fun j=>iteratedDeriv j (clippedTrace (pairG s L H a))
theorem polar_chain(s:Bool){L H a:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100)(ap:0≤a)(au:a≤106/100):
 chain (polarJets s L H a):=by
 have sm:=clipped_smooth (f:=pairG s L H a) (fun _ tl tu=>real_pair_analytic s lo hp hu ap au tl tu)
 intro j x
 have sn:=contDiff_infty.mp sm (j+1)
 simpa only[polarJets,iteratedDeriv_succ] using (sn.differentiable_iteratedDeriv j (by exact_mod_cast j.lt_succ_self) x).hasDerivAt
theorem genuine_symbol_decay(s:Bool){L H a:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100)
 (ap:0≤a)(au:a≤106/100)(sa:1/2<Real.sin (a/2)){k:ℤ}(nk:k≠0):
 ‖Operator.physCoeff (clippedTrace (pairG s L H a)) k‖≤polarCap/|(k:ℝ)|^12:=by
 have h:=polar_chain s lo hp hu ap au
 have z:=polar_jet_decay h (k:=k) (fun {t} tl tu j _=>by
   change ‖iteratedDeriv j (clippedTrace (pairG s L H a)) t‖≤_
   rw[clipped_jets (real_pair_analytic s lo hp hu ap au (by linarith) (by linarith)) tl (by linarith)]
   exact cauchy_pair s lo hp hu ap au sa tl (by linarith) j) nk
 simpa only[polarJets,iteratedDeriv_zero] using z
theorem genuine_total(s:Bool){L H a:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100)
 (ap:0≤a)(au:a≤106/100)(sa:1/2<Real.sin (a/2))(x:ℤ→ℂ){C:ℝ}(hx:∀k,‖x k‖≤C):
 let f:=clippedTrace (pairG s L H a)
 let hf:Continuous f:=(clipped_smooth (f:=pairG s L H a) (fun _ tl tu=>real_pair_analytic s lo hp hu ap au tl tu)).continuous
 ‖(∑'k:ℤ,Operator.physCoeff f k*x k)-∑k∈retained 125,Operator.sample f hf 1024 k*x k‖≤(601/10^7)*C:=
 total_retained_error _ (fun _ n=>genuine_symbol_decay s lo hp hu ap au sa n) x hx
#print axioms genuine_total
end
end SphericalDesigns.Construction.PolarSinc

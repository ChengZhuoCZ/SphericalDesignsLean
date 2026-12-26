import SphericalDesigns.Box954.PeriodicWords
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Complex BoxFFT Kernel Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954.SourceSolve
noncomputable section
set_option maxHeartbeats 2400000
set_option maxRecDepth 65536
namespace AtSite
variable (P:(j:Fin 504)→AtSite j)
lemma wrapped_high(total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)(n:ℕ)(hn:16≤n)(j:ℤ):
 ‖wrapped P n j‖≤(Beta.Bhat n:ℝ)/n.factorial:=by
 unfold wrapped;split_ifs with h
 · rw[full_abs];let i:Fin 504:=⟨(j%1009).toNat,h⟩
   simpa only[Complex.norm_real,Real.norm_eq_abs] using (P i).actual_high (one_site_energy _ total i) n hn
 · rw[norm_zero]
   exact (norm_nonneg _).trans ((P 0).actual_high (one_site_energy P total 0) n hn)
lemma cap_original(n:Fin 15):allSrc[n.val]! = caps[n.val]!:=rfl
lemma wrapped_low(total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)(n:Fin 15)(j:ℤ):
 ‖wrapped P (n.val+1) j‖≤(normCap n:ℝ):=by
 unfold wrapped;split_ifs with h
 · rw[full_abs]
   let i:Fin 504:=⟨(j%1009).toNat,h⟩
   have a:=((P i).site_caps n (one_site_energy _ total i)).1
   rw[abs_mul,abs_of_pos (by norm_num[srcs]:(0:ℝ)<srcs),cap_original] at a
   unfold normCap;push_cast
   apply (le_div_iff₀ (by norm_num : 0<(10:ℝ)^8)).2
   rw[mul_comm]
   have scl:(srcs:ℝ)=(10:ℝ)^8:=by norm_num[srcs]
   rw[scl] at a
   exact a
 · rw[norm_zero];unfold normCap;push_cast;apply div_nonneg _ (by positivity)
   exact_mod_cast (allCapNonneg n).1
/-- Actual physical sources in every order, for one motion array and one
common angular box, directly feed the true untruncated convolution error. -/
theorem motion_true_tail(c:Bool)(dest:ℤ)(total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 let x:=fun b k=>wrapped P b (dest-k)
 ‖((∑n:Fin 15,∑'k:ℤ,termKernel c n k*x (n.val+1) k)+
 totalConvolution c (Operator.realRatio 4) (fun b k=>x b (-k)))-
 (∑n:Fin 15,∑k∈retained 125,tabTerm c n k*x (n.val+1) k)‖+
 (∑n:Fin 15,(reflectCharge n:ℝ))<6/10^7:=
 by
 dsimp only
 exact true_both_tails c (fun b k=>wrapped P b (dest-k)) (fun b hb k=>wrapped_high P total b hb (dest-k)) (fun n k=>wrapped_low P total n (dest-k))
end AtSite
#print axioms AtSite.motion_true_tail
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

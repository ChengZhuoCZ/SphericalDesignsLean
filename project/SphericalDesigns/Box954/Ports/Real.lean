import SphericalDesigns.Box954.PhysicalFar
import SphericalDesigns.Box954.Ports.Raw
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Complex Kernel.Characteristic.Direct954
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
lemma world_raw (budget:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)(n:Fin 15)(d:ℤ):
 ‖extWorld P n d‖≤(PortCheck.rawCap n.val d:ℝ):=by
 unfold extWorld PortCheck.rawCap
 by_cases h:0≤d ∧ d<504
 · rw[dif_pos h,if_pos h,signedWorld_abs]
   exact (P ⟨d.toNat,by omega⟩).site_rawcap n (one_site_energy P budget _)
 · simp only[dif_neg h,if_neg h,norm_zero,Int.cast_zero,le_refl]
theorem cropped_packet (budget:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)(c:Fin 2)(d:ℤ):
 ‖(∑n:Fin 15,∑i:Fin 250,(kfun c n.val (offs i):ℂ)*extWorld P n (d-offs i))/(dex*srcs:ℂ)‖≤(PortCheck.up c.val d:ℝ):=by
 rw[norm_div,show ‖(dex*srcs:ℂ)‖=(dex*srcs:ℝ) by norm_num[dex,srcs]]
 unfold PortCheck.up
 rw[finite_sum];push_cast
 apply div_le_div_of_nonneg_right _ (by norm_num[dex,srcs])
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro n _
 unfold PortCheck.cropped;rw[finite_sum];push_cast
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro i _
 rw[norm_mul]
 have kv:‖(kfun c n.val (offs i):ℂ)‖=(absI (kfun c n.val (offs i)):ℝ):=by
  unfold absI; rw[←Complex.ofReal_intCast,Complex.norm_real,Real.norm_eq_abs];norm_cast
 rw[kv];exact mul_le_mul_of_nonneg_left (world_raw P budget n (d-offs i)) (kv ▸ norm_nonneg _)
#print axioms cropped_packet
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

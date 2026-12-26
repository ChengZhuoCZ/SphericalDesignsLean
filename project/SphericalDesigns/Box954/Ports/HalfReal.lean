import SphericalDesigns.Box954.Ports.Real
import SphericalDesigns.Box954.Ports.Half
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Complex Kernel.Characteristic.Direct954
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
namespace AtSite
variable (P:(j:Fin 504)→AtSite j)
theorem half_packet (budget:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)(c:Fin 2)(d:ℤ)(south:Bool)
 (out:if south then 503+(if c.val=0 then 1 else 12)≤d else d≤ -(if c.val=0 then 1 else 12)):
 ‖(∑n:Fin 15,∑i:Fin 250,(kfun c n.val (offs i):ℂ)*extWorld P n (d-offs i))/(dex*srcs:ℂ)‖≤(PortCheck.halfCharge c.val south:ℝ):=by
 rw[norm_div,show ‖(dex*srcs:ℂ)‖=(dex*srcs:ℝ) by norm_num[dex,srcs]]
 unfold PortCheck.halfCharge;rw[finite_sum];push_cast;apply div_le_div_of_nonneg_right _ (by norm_num[dex,srcs])
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro n _
 unfold PortCheck.halfBand;rw[finite_sum];push_cast;apply (norm_sum_le ..).trans;apply sum_le_sum;intro i _
 by_cases h:PortCheck.survives c.val south (offs i)=true
 · simp only[offs] at h
   simp only[h,↓reduceIte,Int.cast_mul]
   have kv:‖(kfun c n.val (offs i):ℂ)‖=(absI (kfun c n.val (offs i)):ℝ):=by
    unfold absI;rw[←Complex.ofReal_intCast,Complex.norm_real,Real.norm_eq_abs];norm_cast
   rw[norm_mul,kv]
   exact mul_le_mul_of_nonneg_left (world_caps P budget n (d-offs i)).1 (by unfold absI; positivity)
 · have h0:¬(0≤d-offs i ∧ d-offs i<504):=by
    intro hp;apply h
    unfold PortCheck.survives
    cases south <;>simp_all only[Bool.false_eq_true,↓reduceIte,decide_eq_true_eq] <;>omega
   unfold extWorld;rw[dif_neg h0,mul_zero,norm_zero]
   simpa only[offs,if_neg (by simpa only[offs] using h),Int.cast_zero] using (le_rfl : (0:ℝ)≤0)
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

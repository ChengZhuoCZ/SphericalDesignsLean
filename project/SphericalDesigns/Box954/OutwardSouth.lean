import SphericalDesigns.Box954.WindowPair
import SphericalDesigns.Box954.OutwardNorth
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel.Characteristic.Direct954 Joint954
noncomputable section
set_option maxHeartbeats 1400000
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
lemma front_sums(s c:Bool)(d:ℤ)(m:ℕ):
 (∑n:Fin 15,frontQ P s c d m n)=windowPacket P s c d m:=by
 unfold frontQ chartQ closedQ windowPacket packet
 push_cast
 simp_rw[show ∀a b:ℂ,a/10^12*(b/(srcs:ℂ))=a*b/(dex*srcs:ℂ) by intro a b;norm_num[dex,srcs];ring]
 simp_rw[←sum_div];congr 1
 rw[sum_comm (f:=fun (i:Fin m)(n:Fin 15)=>(extterm c n (d-(i.val:ℤ)):ℂ)*
     (((yr P s i.val n.val:ℝ):ℂ)+((hr P s i.val n.val:ℝ):ℂ)))]
 apply sum_congr rfl;intro n _
 have h:=to_site_order c n d (fun j:Fin m=>uword P s n j.val)
 rw[Fin.sum_univ_eq_sum_range (fun i:ℕ=>(cf c n.val i:ℂ)*extendWindow (fun j:Fin m=>uword P s n j.val) (d-((i:ℤ)-125)))] at h
 convert h using 1
 · apply sum_congr rfl;intro i _;rw[show d+125-(i:ℤ)=d-((i:ℤ)-125) by ring]
 · simp only[uword,Complex.ofReal_add]
lemma rear_sums(c:Bool)(d:ℤ){m:ℕ}(upper:d+125<m)(mh:m≤252):
 packetNL P c (503-d)=∑n:Fin 15,sideOrder true n*rearQ P c d m n:=by
 unfold packetNL rearQ
 rw[sum_div];apply sum_congr rfl;intro n _
 rw[sum_div,mul_sum]
 rw[←Fin.sum_univ_eq_sum_range (fun i:ℕ=>sideOrder true n*
    (closedQ c n i*chartQ P true n m (d+(i:ℤ)-125))) 250]
 apply sum_congr rfl;intro i _
 have z:=chartQ_eq P true n m (d+(i.val:ℤ)-125) (by omega) mh
 change extWorld P n (503-(d+(i.val:ℤ)-125))/(srcs:ℂ)=_ at z
 rw[data_at_offset,show 503-d-offs i=503-(d+(i.val:ℤ)-125) by unfold offs;ring]
 unfold closedQ chartQ at *
 rw[show (cf c n.val i.val:ℂ)*extWorld P n (503-(d+(i.val:ℤ)-125))/(dex*srcs:ℂ)=
   ((cf c n.val i.val:ℂ)/10^12)*(extWorld P n (503-(d+(i.val:ℤ)-125))/(srcs:ℂ)) by norm_num [dex,srcs];ring,z];ring
/-- One global source and the same signed nonlinear convolution provide the
southern port.  No equality between the two endpoint defects is assumed. -/
theorem south_readout(c:Bool)(d:ℤ){m:ℕ}(window:d+125<m)(north:m≤252)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖windowPacket P true c d m-orient c*packetNL P c (503-d)‖≤∑n:Fin 15,(reflectCharge n:ℝ):=by
 rw[←front_sums,rear_sums P c d window north,mul_sum,←sum_sub_distrib]
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro i _;exact south_order P c d window north i total
theorem outward_near(c s:Bool)(d:ℤ){m:ℕ}(lower: -126≤d)(window:d+125<m)(mh:m≤252)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖windowPacket P s c d m-(if s then orient c else 1)*actualNL P c (if s then 503-d else d)‖<(ep:ℝ):=by
 cases s
 · simp only[Bool.false_eq_true,↓reduceIte,one_mul]
   rw[←north_readout P c d window mh,norm_sub_rev]
   exact range_enclosure P c d (by omega) (by omega) total
 · simp only[↓reduceIte]
   have a:=motion_true_tail P c (503-d) total
   change ‖actualNL P c (503-d)-retainedNL P c (503-d)‖+_<_ at a
   rw[retained_equals_packet_range P c (503-d) (by omega) (by omega)] at a
   have b:=south_readout P c d window mh total
   have diff:=norm_add_le (windowPacket P true c d m-orient c*packetNL P c (503-d))
    (orient c*(packetNL P c (503-d)-actualNL P c (503-d)))
   rw[show windowPacket P true c d m-orient c*packetNL P c (503-d)+
       orient c*(packetNL P c (503-d)-actualNL P c (503-d))=
         windowPacket P true c d m-orient c*actualNL P c (503-d) by ring,
     norm_mul,show ‖orient c‖=1 by cases c <;>simp[orient],one_mul,norm_sub_rev (packetNL ..)] at diff
   simp only [ep,Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat];linarith only[diff,a,b]
#print axioms outward_near
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

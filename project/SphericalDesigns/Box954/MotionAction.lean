import SphericalDesigns.Box954.PeriodSupport
import SphericalDesigns.Joint954.FourierLookup
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Complex Real Finset BoxFFT Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1600000
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
def actualNL(c:Bool)(j:ℤ):ℂ:=
 let x:=fun b k=>wrapped P b (j-k)
 (∑n:Fin 15,∑'k:ℤ,termKernel c n k*x (n.val+1) k)+
 totalConvolution c (Operator.realRatio 4) (fun b k=>x b (-k))
def retainedNL(c:Bool)(j:ℤ):ℂ:=
 ∑n:Fin 15,∑k∈retained 125,tabTerm c n k*wrapped P (n.val+1) (j-k)
def packetNL(c:Bool)(j:ℤ):ℂ:=
 (∑n:Fin 15,∑i:Fin 250,(kfun (classIx c) n.val (offs i):ℂ)*extWorld P n (j-offs i))/(dex*srcs:ℂ)
lemma retained_offsets(f:ℤ→ℂ):(∑k∈retained 125,f k)=∑i:Fin 250,f (offs i):=by
 change _=∑i:Fin 250,f ((i.val:ℤ)-125)
 rw[Fin.sum_univ_eq_sum_range (fun i:ℕ=>f ((i:ℤ)-125))];unfold retained;rw[Int.Ico_eq_finset_map,sum_map]
 apply sum_congr (by decide +kernel);intro i _;congr 1
/-- Actual nonlinear correction from every real exponential image, not an
abstract input satisfying inequalities, with the retained lower-order action
calculated by the identical 7500 signed integers used in the tight row tests. -/
theorem retained_equals_packet_range(c:Bool)(j:ℤ)(lo: -381≤j)(hi:j≤883):
 retainedNL P c j=packetNL P c j:=by
 unfold retainedNL packetNL
 rw[Finset.sum_div];apply sum_congr rfl;intro n _
 rw[retained_offsets,Finset.sum_div];apply sum_congr rfl;intro i _
 rw[←true_support P n (j-offs i) (by unfold offs;omega) (by unfold offs;omega)]
 unfold offs;rw[physical_kernel_word c n i]
 norm_num [dex,srcs] <;>ring
theorem retained_equals_packet(c:Bool)(j:Fin 504):
 retainedNL P c j.val=packetNL P c j.val:=
 retained_equals_packet_range P c j.val (by omega) (by omega)
theorem complete_enclosure(c:Bool)(j:Fin 504)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖actualNL P c j.val-packetNL P c j.val‖+(∑n:Fin 15,(reflectCharge n:ℝ))<(ep:ℝ):=by
 rw[←retained_equals_packet]
 simpa only[ep,Rat.cast_div,Rat.cast_ofNat,Rat.cast_pow] using motion_true_tail P c j.val total
theorem range_enclosure(c:Bool)(j:ℤ)(lo: -381≤j)(hi:j≤883)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖actualNL P c j-packetNL P c j‖ < (ep:ℝ):=by
 have a:=motion_true_tail P c j total
 change ‖actualNL P c j-retainedNL P c j‖+_<_ at a
 rw[retained_equals_packet_range P c j lo hi] at a
 have non:∀i:Fin 15,0≤reflectCharge i:=by decide +kernel
 have x:0≤∑n:Fin 15,(reflectCharge n:ℝ):=sum_nonneg (fun i _=>by exact_mod_cast non i)
 simp only[ep,Rat.cast_div,Rat.cast_ofNat,Rat.cast_pow];linarith only[a,x]
theorem complete_far(c:Bool)(j:Fin 504)(jl:58≤j.val)(ju:j.val≤445)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖actualNL P c j.val‖ < (farLimit (classIx c):ℝ)+(ep:ℝ):=by
 let C:Fin 2:=⟨classIx c,by cases c <;> decide⟩
 have y:=actual_far P C j.val (by exact_mod_cast jl) (by exact_mod_cast ju) total
 have a:‖packetNL P c j.val‖≤(farCharge (classIx c):ℝ):=by
   change ‖_/((dex*srcs:ℂ))‖≤_
   rw[norm_div,all_far_charge]
   have d:‖(dex*srcs:ℂ)‖=(dex*srcs:ℝ):=by norm_num[dex,srcs]
   rw[d];exact div_le_div_of_nonneg_right y (by norm_num[dex,srcs])
 have f:farCharge (classIx c) <farLimit (classIx c):=by
   cases c
   · exact cheap_limits.2.1
   · exact cheap_limits.1
 have re:0≤∑n:Fin 15,(reflectCharge n:ℝ):=by
   apply sum_nonneg;intro n _;exact_mod_cast (show 0≤reflectCharge n from by revert n;decide +kernel)
 have z:=complete_enclosure P c j total
 have ff: (farCharge (classIx c):ℝ)<(farLimit (classIx c):ℝ):=by exact_mod_cast f
 have nt:=norm_sub_norm_le (actualNL P c j.val) (packetNL P c j.val)
 linarith only[nt,z,re,a,ff]
#print axioms complete_enclosure
#print axioms complete_far
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

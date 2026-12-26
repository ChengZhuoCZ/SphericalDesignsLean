import SphericalDesigns.Box954.HighestCentral
import SphericalDesigns.Box954.HighestGeneric
import SphericalDesigns.Box954.ActualUnaliased
import SphericalDesigns.Mass954.TopShape.All
import SphericalDesigns.DiagonalMargins
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered SphericalDesigns.Polar
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 800000
lemma original_shape(j:Fin 504):0<firstSize j ∧ firstSize j≤1500 ∧
 (1227≤firstSize j →45≤(distIx j).val ∧ secondSize j=firstSize j):=all_peak_profiles j
private abbrev Nn(j:Fin 504):=firstSize j
local instance(j:Fin 504):NeZero (firstSize j):=⟨(original_shape j).1.ne'⟩
private def jointTop(q:chartCell)(y:OscRows 953)(j:Fin 504):ℝ:=
 circularPrice topOrder (firstSize j) (distIx j).val 953 (fullCoeff q y j true true) (tailCoeff q y j true) true+
 circularPrice topOrder (firstSize j) (distIx j).val 953 (fullCoeff q y j true false) (tailCoeff q y j false) false
private def binCount(j:Fin 504):ℝ:=if (953:ZMod (firstSize j))= -(953:ZMod (firstSize j)) then 1 else 2
lemma group_top_eq(q:chartCell)(y:OscRows 953)(j:Fin 504):groupFrame q (slice topOrder y) j=(firstSize j:ℝ)*binCount j*jointTop q y j:=by
 unfold groupFrame;rw[full_cut,full_cut,tail_cut,tail_cut,generic_bin_budget]
 change _=_
 have eq:(topOrder.val+1:ZMod (firstSize j))=953:=by change ((952:ℕ):ZMod (firstSize j))+1=953;norm_num
 simp only[binCount,jointTop,eq]
lemma raw_top_central(q:chartCell)(y:OscRows 953)(j:Fin 504)
 (sa:9/10≤Real.sin (siteAngle q j true))(sb:9/10≤Real.sin (siteAngle q j false)):
 (firstSize j:ℝ)/4*‖amp953 y‖^2*(21/1000)*(dS q j true+dS q j false)^2≤groupFrame q (slice topOrder y) j:=by
 have p:=original_shape j
 have low:=Initial.Lanes.strong_slot q (j,true) (show 0<firstSize j from p.1)
 change (143/100:ℝ)*954*|Real.sin (siteAngle q j true)|≤(firstSize j:ℝ) at low
 rw[abs_of_nonneg (by linarith only[sa])] at low
 have hh:(1227:ℝ)≤(firstSize j:ℝ):=by linarith only[low,sa]
 have nn:1227≤firstSize j:=by exact_mod_cast hh
 obtain ⟨d,w⟩:=p.2.2 nn
 have W:secondSize j≠0:=w.trans_ne p.1.ne'
 have e:=joined_central q y j nn p.2.1 d sa sb
 have count:binCount j=2:=if_neg (central_labels nn p.2.1).2.1
 rw[group_top_eq,count];unfold jointTop;simp only[tailCoeff,if_neg W]
 convert mul_le_mul_of_nonneg_left e (show 0≤(firstSize j:ℝ)*2 by positivity) using 1 <;>ring
private lemma angular_norm(q:chartCell)(y:OscRows 953)(j:Fin 504)(b dir:Bool):
 ‖unsignedRows (fullCoeff q y j b dir) topOrder‖≤‖amp953 y‖*|dS q j b|:=by
 rw[local_top_fact, norm_mul,centralZ_size,Complex.norm_real,Real.norm_eq_abs,centralU,abs_mul]
 apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
 apply (mul_le_mul_of_nonneg_right (show |if dir then Real.cos (siteAngle q j b) else (1:ℝ)|≤1 by
  cases dir <;>simp[Real.abs_cos_le_one]) (abs_nonneg _)).trans;rw[one_mul]
theorem top_noncentral_cost(q:chartCell)(y:OscRows 953)(j:Fin 504)
 (h:Real.sin (siteAngle q j true)<9/10 ∨ Real.sin (siteAngle q j false)<9/10):
 -(1500/(954^2)*10^9*954*16/(10^40)^2)*‖topV y‖^2≤groupFrame q (slice topOrder y) j:=by
 have a:=source_angles_positive q j true;have b:=source_angles_positive q j false
 have v:=DiagonalBand.outside_pair a.1.le b.1.le a.2.le b.2.le (within_pair q j) h
 let X:=‖amp953 y‖/10^40
 have x0:0≤X:=by dsimp[X];positivity
 have t(b dir:Bool): ‖unsignedRows (fullCoeff q y j b dir) topOrder‖≤X:=by
  have e:|dS q j b|≤1/10^40:=by cases b;exact v.2;exact v.1
  have hh:=mul_le_mul_of_nonneg_left e (norm_nonneg (amp953 y))
  exact (angular_norm q y j b dir).trans (by dsimp[X];linarith only[hh])
 have u(dir:Bool):‖unsignedRows (tailCoeff q y j dir) topOrder‖≤X:=by
  unfold tailCoeff;split
  · rw[evalTop];simpa using x0
  · exact t false dir
 have one(dir:Bool):=loose_bin_bound topOrder (firstSize j) (distIx j).val (953:ZMod (firstSize j)) _ _ dir (t true dir) (u dir)
 have cost:(-4*10^9)*X^2≤jointTop q y j:=by unfold jointTop;linarith only[one true,one false]
 have pc:0≤binCount j ∧ binCount j≤2:=by unfold binCount;split <;>norm_num
 have nn:(firstSize j:ℝ)≤1500:=by exact_mod_cast (original_shape j).2.1
 have bb:(firstSize j:ℝ)*binCount j≤1500*2:=mul_le_mul nn pc.2 pc.1 (by norm_num)
 have v1:=mul_le_mul_of_nonpos_right bb (show (-4*10^9:ℝ)*X^2≤0 from mul_nonpos_of_nonpos_of_nonneg (by norm_num) (sq_nonneg _))
 have v2:=mul_le_mul_of_nonneg_left cost (mul_nonneg (Nat.cast_nonneg (firstSize j)) pc.1)
 have ff:=mul_le_mul_of_nonneg_right DiagonalBand.factor953_upper (sq_nonneg ‖topV y‖)
 rw[group_top_eq]
 apply le_trans _ (v1.trans v2)
 dsimp only[X];rw[div_pow,amp_size];linarith only[ff]
#print axioms raw_top_central
#print axioms top_noncentral_cost
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

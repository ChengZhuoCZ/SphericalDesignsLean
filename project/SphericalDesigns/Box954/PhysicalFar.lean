import SphericalDesigns.Box954.PhysicalScan
import SphericalDesigns.Box954.SourceAll
import SphericalDesigns.Box954.ZoneAssembly
import SphericalDesigns.Box954.AllZoneWords
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Complex Kernel.Characteristic.Direct954
noncomputable section
set_option maxHeartbeats 1050000
namespace AtSite
lemma cap_pos(k:Fin 15):0≤allSrc[k.val]! ∧ 0≤middleSrc[k.val]!:=by revert k;decide +kernel
theorem site_rawcap {j:Fin 504}(P:AtSite j)(k:Fin 15)(loc:P.E≤(85/1000:ℝ)^2):
 |(srcs:ℝ)*(P.base (k.val+1)+P.moved (k.val+1))| ≤(maxSrc cells[j.val]! k.val:ℝ):=by
 have er:=P.actual_low_motion k loc
 have y:=P.actual_low_base k
 have w:P.allowance≤1:=(div_le_one (by norm_num:(0:ℝ)<(85/1000)^2)).2 loc
 have mp:0≤(unp cells[j.val]!.2.2 k.val:ℝ):=by
   have wt:motionW (seat j.val) k.val*radius^2≤(unp cells[j.val]!.2.2 k.val:ℚ)/srcs:=
     of_decide_eq_true (all_real_motion_caps j k)
   by_contra! bad
   have neg:(unp cells[j.val]!.2.2 k.val:ℚ)<0:=by exact_mod_cast bad
   have b:(unp cells[j.val]!.2.2 k.val:ℚ)/srcs<0:=div_neg_of_neg_of_pos neg (by norm_num [srcs])
   suffices 0≤motionW (seat j.val) k.val by
     exact (not_lt_of_ge (mul_nonneg this (sq_nonneg _))) (wt.trans_lt b)
   have t0 : 0 ≤ offRadius (seat j.val) := by unfold offRadius;split_ifs <;>decide +kernel
   have r0 : 0 ≤ radius := by decide +kernel
   unfold motionW;dsimp only
   apply add_nonneg
   · exact div_nonneg (mul_nonneg (by norm_num) (pow_nonneg t0 _)) (by positivity)
   · split_ifs
     · exact le_refl _
     · exact div_nonneg (pow_nonneg (add_nonneg t0 r0) _) (mul_nonneg (by norm_num) (by positivity))
 have E:=er.trans (by simpa only[mul_one] using mul_le_mul_of_nonneg_left w mp)
 have Y:|(srcs:ℝ)*P.base (k.val+1)|≤max (-(unp cells[j.val]!.1 k.val:ℝ)) (unp cells[j.val]!.2.1 k.val:ℝ):=by
   rw[abs_le];constructor
   · linarith only [le_max_left (-(unp cells[j.val]!.1 k.val:ℝ)) (unp cells[j.val]!.2.1 k.val:ℝ),y.1]
   · exact y.2.trans (le_max_right ..)
 have H:|(srcs:ℝ)*(P.base (k.val+1)+P.moved (k.val+1))|≤(maxSrc cells[j.val]! k.val:ℝ):=by
   rw[mul_add];unfold maxSrc;push_cast;exact (abs_add_le ..).trans (add_le_add Y E)
 exact H
theorem site_caps {j:Fin 504}(P:AtSite j)(k:Fin 15)(loc:P.E≤(85/1000:ℝ)^2):
 let v:ℝ:=(srcs:ℝ)*(P.base (k.val+1)+P.moved (k.val+1))
 |v|≤(allSrc[k.val]!:ℝ) ∧ (48≤j.val→j.val≤455→|v|≤(middleSrc[k.val]!:ℝ)):=by
 have Q:=of_decide_eq_true (show physicalCap j.val k.val=true by simpa only[Nat.zero_add] using all_SourceAll j k)
 have H:=site_rawcap P k loc
 exact ⟨H.trans (by exact_mod_cast Q.1),fun a b=>H.trans (by exact_mod_cast Q.2 ⟨a,b⟩)⟩
variable (P:(j:Fin 504)→AtSite j)
/-- Convert outward-chart moments to the actual unreflected direction.
Reversing the meridian changes the sign of an odd-order moment, but not
its magnitude. No symmetry between the two distinct central masses. -/
def signedWorld (n:Fin 15)(j:Fin 504):ℂ:=
 let w:ℝ:=(srcs:ℝ)*((P j).base (n.val+1)+(P j).moved (n.val+1))
 ((if 252≤j.val then (-1:ℝ)^(n.val+1)*w else w):ℝ)
def extWorld (n:Fin 15)(i:ℤ):ℂ:=if h : 0 ≤ i ∧ i < 504 then
 signedWorld P n ⟨i.toNat,by omega⟩ else 0
lemma signedWorld_abs(n:Fin 15)(j:Fin 504):
 ‖signedWorld P n j‖=|(srcs:ℝ)*((P j).base (n.val+1)+(P j).moved (n.val+1))|:=by
 unfold signedWorld;dsimp only;rw[Complex.norm_real,Real.norm_eq_abs]
 split_ifs <;>simp [abs_mul,abs_pow]
theorem world_caps (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)(n:Fin 15)(i:ℤ):
 ‖extWorld P n i‖ ≤ (allSrc[n.val]!:ℝ) ∧ (48 ≤ i → i ≤ 455 → ‖extWorld P n i‖≤(middleSrc[n.val]!:ℝ)):=by
 unfold extWorld;split_ifs with hp
 · rw[signedWorld_abs];have c:=(P ⟨i.toNat,by omega⟩).site_caps n (one_site_energy P total _)
   exact ⟨c.1,fun a b=>c.2 (by dsimp;omega) (by dsimp;omega)⟩
 · rw[norm_zero];exact ⟨by exact_mod_cast (cap_pos n).1,fun _ _=>by exact_mod_cast (cap_pos n).2⟩
theorem actual_far(c:Fin 2)(d:ℤ)(ld:58≤d)(hd:d≤445)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)
 :
 ‖∑n:Fin 15,∑i:Fin 250,(kfun c n.val (offs i):ℂ)*extWorld P n (d-offs i)‖≤
 ∑n:Fin 15,((zoneAmt c 0 n.val:ℝ)*middleSrc[n.val]!+(zoneAmt c 1 n.val:ℝ)*allSrc[n.val]!):=
 by
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro n _
 have b:=far_kernel c.val n.val d ld hd (extWorld P n) (fun i=>(world_caps P total n i).1) (fun i=>(world_caps P total n i).2)
 have eq0 : zoneWord c.val 0 n.val=zoneAmt c.val 0 n.val:=all_zone_words c ⟨0,by decide⟩ n
 have eq1 : zoneWord c.val 1 n.val=zoneAmt c.val 1 n.val:=all_zone_words c ⟨1,by decide⟩ n
 rw[eq0,eq1] at b
 exact b
end AtSite
#print axioms AtSite.actual_far
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

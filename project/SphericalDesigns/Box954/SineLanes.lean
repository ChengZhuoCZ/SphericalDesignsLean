import SphericalDesigns.Box954.SineLanes.Verified
import SphericalDesigns.Box954.CloudSeparation
import SphericalDesigns.Box954.CloudVertices
import SphericalDesigns.AngularMajorant
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 500000
lemma cap_correct (j:Fin 504):((Transition.Geom.Raw.threshold (distIx j).val:ℚ):ℝ)=cn (level j.val)/100:=by
 change ((Transition.Geom.Raw.threshold (min 125 (level j.val)):ℚ):ℝ)=_
 by_cases a:level j.val=0
 · simp [a,Transition.Geom.Raw.threshold,cn] <;>norm_num
 by_cases b:level j.val=1
 · simp [b,Transition.Geom.Raw.threshold,cn] <;>norm_num
 by_cases c:level j.val=2
 · simp [c,Transition.Geom.Raw.threshold,cn] <;>norm_num
 by_cases e:level j.val=3
 · simp [e,Transition.Geom.Raw.threshold,cn] <;>norm_num
 have p:4≤min 125 (level j.val):=by omega
 simp only [Transition.Geom.Raw.threshold,show min 125 (level j.val)≠0 by omega,
  show min 125 (level j.val)≠1 by omega,show min 125 (level j.val)≠2 by omega,show min 125 (level j.val)≠3 by omega,
  cn,a,b,c,e,if_false] <;>norm_num
lemma angle_enclosed(j:Fin 504){u:ℝ}(hu:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ)):
 (ln (level j.val):ℝ)/denom≤localPhi j u ∧ localPhi j u≤(hn (level j.val):ℝ)/denom:=by
 let d:=level j.val
 have chk:=all_lanes j
 change 0<ln d ∧ tol d≤pivot d 3141592 ∧ _ at chk
 have hup:=abs_le.mp hu;rw[cap_correct] at hup
 have lp:=mul_le_mul_of_nonneg_left pi_gt_d6.le (show 0≤4*(d:ℝ)+3 by positivity)
 have hp:=mul_le_mul_of_nonneg_left pi_lt_d6.le (show 0≤4*(d:ℝ)+3 by positivity)
 change (ln d:ℝ)/denom≤(((d:ℝ)+3/4)*(2*π*954/1009)+u)/954 ∧ (((d:ℝ)+3/4)*(2*π*954/1009)+u)/954≤(hn d:ℝ)/denom
 unfold ln hn;rw[Nat.cast_sub chk.2.1]
 unfold pivot denom tol
 push_cast
 constructor <;>nlinarith only[lp,hp,hup.1,hup.2]
/-- Finite true population to physical cone of resonant orders, including
all confidence boxes, either hemisphere, and all nonempty split rings.
At true levels 1,2,5 use 1.40 instead of 1.43. -/
theorem original_ratio (j:Fin 504){u:ℝ}(hu:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ)):
 5*(level j.val+1)≤firstSize j ∧
 (un (level j.val):ℝ)/100*954*sin (phi j (chartSign j u))≤(firstSize j:ℝ):=by
 let d:=level j.val
 let q:=firstSize j
 have h:=all_lanes j
 change 0<ln d ∧ tol d≤pivot d 3141592 ∧ 5*(d+1)≤q ∧
  (un d*954≤100*q ∨ un d*954*(120*hn d*denom^4+(hn d)^5)≤100*q*120*denom^5+un d*954*20*(ln d)^3*denom^2) at h
 refine ⟨h.2.2.1,?_⟩
 rw[global_sine]
 exact Transition.Geom.scaled_upper (show 0<(denom:ℝ) by norm_num[denom])
  (Nat.cast_nonneg (ln d)) (angle_enclosed j hu).1 (angle_enclosed j hu).2
  (Nat.cast_nonneg (un d)) (by
   rcases h.2.2.2 with c|c
   · left;exact_mod_cast c
   · right;exact_mod_cast c)
#print axioms original_ratio
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes

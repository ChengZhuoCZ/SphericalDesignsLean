import SphericalDesigns.Box954.OnePhysicalMotion
import SphericalDesigns.Box954.CountGapData
import SphericalDesigns.PhaseSeparation
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1100000
/-- Fold only the *angle bound*, not the actual masses or the physical
signs.  x <= 1 is deliberate: the elementary cubic is a uniform lower
bound for sin on both hemispheres, including the equatorial cells. -/
lemma sine_changed_lat {x θ:ℝ}(xp:0≤x)(one:x≤1)(lx:x≤θ)(ux:x≤π-θ):
 5*x/6≤sin θ:=by
 have sp:=Transition.Geom.sin_after_cubic xp
 have square:= (sq_le_sq₀ xp zero_le_one).2 one
 have mult:=mul_le_mul_of_nonneg_right square xp
 have sm:x^3≤x:=by nlinarith only[mult]
 have sin0:5*x/6≤sin x:=by linarith only[sp,sm]
 apply sin0.trans
 by_cases e:θ≤π/2
 · exact sin_le_sin_of_le_of_le_pi_div_two (by linarith only[pi_pos,xp]) e lx
 · rw[←sin_pi_sub θ]
   exact sin_le_sin_of_le_of_le_pi_div_two (by linarith only[pi_pos,xp]) (by linarith only[e]) ux
def rawcap(j:Fin 504):ℝ:=(Fast.edgeBudget j.val:ℝ)/4000
lemma true_edge_raw(j:Fin 504){u:ℝ}(b:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ)):
 |u|≤rawcap j:=by
 have a:=(Rat.cast_le (K:=ℝ)).2 (actual_threshold j)
 have e:Fast.rawLevel j.val=0 ↔ j.val=0 ∨ j.val=503:=by unfold Fast.rawLevel;omega
 unfold rawcap Fast.edgeBudget
 by_cases h:j.val=0 ∨ j.val=503
 · rw[if_pos h] at a;rw[if_pos (e.2 h)];norm_num at a ⊢;linarith
 · rw[if_neg h] at a;rw[if_neg (fun t=>h (e.1 t))];norm_num at a ⊢;linarith
def sBound(j:Fin 504):ℝ:=((Fast.rawLevel j.val:ℝ)+3/4)*(5929/1000)-rawcap j
theorem physical_poly_count (j:Fin 504){u:ℝ}
 (offset:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ)):
 (firstSize j:ℝ)<4*954*sin (localPhi j u) ∧ (secondSize j:ℝ)<4*954*sin (localPhi j u):=by
 let k:=Fast.rawLevel j.val
 have kk:k≤251:=by dsimp[k,Fast.rawLevel];omega
 have kc:(k:ℝ)≤251:=by exact_mod_cast kk
 have kp:0≤(k:ℝ):=by positivity
 have a:=true_edge_raw j offset
 let h:ℝ:=2*π*954/1009
 have h0:5929/1000≤h:=by unfold h;linarith only[Real.pi_gt_d2]
 have hpos:0≤h:=by linarith only[h0]
 have kp2:0≤(k:ℝ)+3/4:=by linarith
 have d:=mul_le_mul_of_nonneg_left h0 kp2
 have same:localPhi j u=(((k:ℝ)+3/4)*h+u)/954:=rfl
 have top:π*954=(504+1/2)*h:=by unfold h;ring
 have mid: (2*((k:ℝ)+3/4))*h≤(504+1/2)*h:=
    mul_le_mul_of_nonneg_right (by linarith only[kc]) hpos
 have z:(sBound j)≤954*localPhi j u ∧ (sBound j)≤954*(π-localPhi j u):=by
   dsimp only[sBound];change ((k:ℝ)+3/4)*(5929/1000)-rawcap j≤_ ∧ _
   rw[same];constructor <;> nlinarith only[d,top,mid,(abs_le.mp a).1,(abs_le.mp a).2]
 have N:=of_decide_eq_true (Fast.radiusCountChecks j)
 change 12000*Fast.polySize j.val<10*(954*4000) ∧
   12000*Fast.polySize j.val+10*Fast.edgeBudget j.val <10*((4*k+3)*5929) at N
 have idsize:Fast.polySize j.val=firstSize j:=rfl
 rw[idsize] at N
 have p1:(12000:ℝ)*(firstSize j:ℝ)<10*(954*4000):=by exact_mod_cast N.1
 have p2:(12000:ℝ)*(firstSize j:ℝ)+10*(Fast.edgeBudget j.val:ℝ)<10*((4*(k:ℝ)+3)*5929):=by exact_mod_cast N.2
 have sq0:(firstSize j:ℝ)<10*(sBound j)/3:=by
   dsimp only[sBound,rawcap];change _<10*(((k:ℝ)+3/4)*(5929/1000)-_)/3
   linarith only[p2]
 have H:(firstSize j:ℝ)<4*954*(5*(min 1 (sBound j/954))/6):=by
   rcases le_total 1 (sBound j/954) with ha|ha
   · rw[min_eq_left ha];linarith only[p1]
   · rw[min_eq_right ha];linarith only[sq0]
 have pos:0<sBound j:=by nlinarith only[sq0,show 0≤(firstSize j:ℝ) by positivity]
 have n:=sine_changed_lat (θ:=localPhi j u) (x:=min 1 (sBound j/954)) (le_min (by norm_num) (by positivity))
   (min_le_left ..) ((min_le_right ..).trans (by linarith only[z.1])) ((min_le_right ..).trans (by linarith only[z.2]))
 have out:(firstSize j:ℝ)<4*954*sin (localPhi j u):=H.trans_le (mul_le_mul_of_nonneg_left n (by norm_num))
 refine ⟨out,?_⟩
 have ss:=actual_split j
 by_cases p:(distIx j).val=0
 · rw[if_pos p] at ss;rw[ss.2.2];exact lt_of_le_of_lt (by exact_mod_cast (Nat.zero_le (firstSize j))) out
 · rw[if_neg p] at ss;simpa only[ss.2] using out
/-- Different groups are separated for every admissible box input,
irrespective of whether or how differently the opposite ends round. -/
theorem cross_group_gap{j k:Fin 504}(ord:j<k){u v:ℝ}(ua:|u|≤9/10)(va:|v|≤9/10)(p q:ℝ)
 (jlat:phi j u∈Set.Icc 0 π)(klat:phi k v∈Set.Icc 0 π):
 2*((85:ℝ)/1000/954)<dist (latlon (phi j u) p) (latlon (phi k v) q):=by
 have v0:(j.val:ℝ)+1≤k.val:=by exact_mod_cast (show j.val+1≤k.val from ord)
 have h0:(5929/1000:ℝ)≤2*π*954/1009:=by linarith only[Real.pi_gt_d2]
 have dh:=mul_le_mul_of_nonneg_right v0 (show (0:ℝ)≤2*π*954/1009 by positivity)
 have diff:1/(2*(954:ℝ))< |phi j u-phi k v|:=by
   apply lt_of_lt_of_le _ (neg_le_abs _);unfold phi
   nlinarith only[dh,h0,(abs_le.mp ua).2,(abs_le.mp va).1]
 exact lt_trans (by norm_num) (seed_latitude_margin 954 (by norm_num) jlat klat diff)
#print axioms physical_poly_count
#print axioms cross_group_gap
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

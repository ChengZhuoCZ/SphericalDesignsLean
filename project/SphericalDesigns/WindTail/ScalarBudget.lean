import SphericalDesigns.WindTail.ScalarProfile
import SphericalDesigns.TransitionEnergy
namespace SphericalDesigns.Mask.Tail
open Real Set Finset MeasureTheory Coefficients SphericalDesigns.Polar SphericalDesigns.Construction.MeridianFourier
open SphericalDesigns.Construction.Transition
open scoped Interval
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000
lemma weight_49 {L y:ℝ}(hl:950≤L)(hy:50≤y)(hz:y≤π*L-50):49≤wScale L y:=by
 have lp:0<L:=by linarith
 have W:=reflected_weight lp (by norm_num:0≤(50:ℝ)) hy hz
 have cu:=Geom.sin_after_cubic (show 0≤(50:ℝ)/L by positivity)
 have B:=mul_le_mul_of_nonneg_left cu lp.le
 have y0:0≤50/L:=by positivity
 have yu:50/L≤1/10:= (div_le_iff₀ lp).mpr (by linarith only[hl])
 have sq:=sq_le_sq' (by linarith only[y0]:-(1/10)≤50/L) yu
 have re:L*(50/L-(50/L)^3/6)=50*(1-(50/L)^2/6):=by field_simp <;> ring
 rw[re] at B
 apply le_trans _ W
 linarith only[B,sq]
lemma fixed_taylor_cap {E x Z:ℝ}(ep:0≤E)(hx:0≤x)(hu:x≤50)
 (h:Z^2≤(2/π*E)/(Nat.factorial 159:ℝ)^2*x^(2*159)):Z^2≤E/100000:=by
 have p:0<(Nat.factorial 159:ℝ):=by exact_mod_cast Nat.factorial_pos _
 have d: (100000:ℕ)*50^(2*159)≤(Nat.factorial 159)^2:=by decide +kernel
 have D: (100000:ℝ)*50^(2*159)≤(Nat.factorial 159:ℝ)^2:=by exact_mod_cast d
 have R:=pow_le_pow_left₀ hx hu (2*159)
 have k: 0≤(2/π*E)/(Nat.factorial 159:ℝ)^2:=by positivity
 have U:2/π≤1:=(div_le_one pi_pos).2 (by linarith only[pi_gt_three])
 have u:=mul_le_of_le_one_left ep U
 have A:=mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right u (sq_nonneg (Nat.factorial 159:ℝ))) (show 0≤(50:ℝ)^(2*159) by positivity)
 apply (h.trans (mul_le_mul_of_nonneg_left R k)).trans (A.trans ?_)
 have c:50^(2*159:ℕ)/(Nat.factorial 159:ℝ)^2≤1/100000:=by
    apply (div_le_div_iff₀ (sq_pos_of_pos p) (by norm_num:(0:ℝ)<100000)).2
    simpa only[mul_one,one_mul,mul_comm (50^(2*159:ℕ):ℝ) (100000:ℝ)] using D
 have H:=mul_le_mul_of_nonneg_left c ep
 convert H using 1 <;>ring
theorem scalar_unweighted {r k L:ℕ}(top:r+2+k<L)(mass:310≤r+2)(hl:950≤L)(a:Fin (k+1)→ℝ)(b:Bool):
 let f:=scalarProfile r k L a b;let T:=π*L
 (∫y in (0:ℝ)..T,f y^2)≤22/1000*(∫y in (0:ℝ)..T,wScale L y*f y^2):=by
 let f:=scalarProfile r k L a b;let T:=π*L;let u:=fun y=>f y^2;let v:=fun y=>wScale L y*u y
 let E:=∫y in (0:ℝ)..T,u y
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have hL:(950:ℝ)≤L:=by exact_mod_cast hl
 have T0:100≤T:=by let W:=mul_le_mul_of_nonneg_right pi_gt_three.le lp.le;dsimp[T];linarith
 have T1:0≤T:=by linarith
 have ep:0≤E:=intervalIntegral.integral_nonneg T1 (fun _ _=>sq_nonneg _)
 obtain ⟨A,z,rep⟩:=scalar_representation top mass a b
 have fS:ContDiff ℝ (159:ℕ) f:=by dsimp[f];rw[rep];exact smooth_profile ..
 have uc:Continuous u:=fS.continuous.pow 2
 have wc:Continuous (wScale L):=by unfold wScale;fun_prop
 have vc:Continuous v:=wc.mul uc
 have der(y:ℝ):(iteratedDeriv 159 f y)^2≤2/π*E:=scalar_bernstein top mass a b 159 y
 have zero(j:ℕ)(lt:j<159)(y:ℝ)(z:sin (y/L)=0):iteratedDeriv j f y=0:=scalar_vanishing mass lt a b y z
 have caps(x:ℝ)(hx:x∈Icc (0:ℝ) 50):u x≤E/100000 ∧ u (T-x)≤E/100000:=by
   have n:=taylor_vanishing 159 fS (fun j hj=>zero j hj 0 (by simp)) der hx.1
   have s:=taylor_vanishing 159 (show ContDiff ℝ (159:ℕ) (fun z=>f (T-z)) by fun_prop)
    (fun j hj=>by rw[reflected_deriv,sub_zero,zero j hj T (by dsimp[T];rw[mul_div_cancel_right₀ _ lp.ne',sin_pi]),mul_zero])
    (fun y=>by rw[reflected_deriv,mul_pow,←pow_mul,Nat.mul_comm 159 2,pow_mul];simpa using der (T-y)) hx.1
   exact ⟨fixed_taylor_cap ep hx.1 hx.2 n,fixed_taylor_cap ep hx.1 hx.2 s⟩
 have left:(∫y in (0:ℝ)..50,u y)≤50*(E/100000):=by
   have G:=intervalIntegral.integral_mono_on (μ:=volume) (show (0:ℝ)≤50 by norm_num) (uc.intervalIntegrable ..)
     (continuous_const.intervalIntegrable ..) (fun x hx=>(caps x hx).1)
   simpa only[intervalIntegral.integral_const,sub_zero,smul_eq_mul] using G
 have right:(∫y in T-50..T,u y)≤50*(E/100000):=by
   have G:=intervalIntegral.integral_mono_on (μ:=volume) (show T-50≤T by linarith) (uc.intervalIntegrable ..)
     (continuous_const.intervalIntegrable ..) (fun x hx=>by
        have C: T-x∈Icc (0:ℝ) 50:=⟨by linarith only[hx.2],by linarith only[hx.1]⟩
        simpa only[sub_sub_cancel] using (caps _ C).2)
   simpa only[intervalIntegral.integral_const,sub_sub_cancel,smul_eq_mul] using G
 have mid:(49:ℝ)*(∫y in (50:ℝ)..T-50,u y)≤∫y in (50:ℝ)..T-50,v y:=by
   rw[←intervalIntegral.integral_const_mul]
   apply intervalIntegral.integral_mono_on (by linarith only[T0]) ((continuous_const.mul uc).intervalIntegrable ..) (vc.intervalIntegrable ..)
   exact fun y hy=>mul_le_mul_of_nonneg_right (weight_49 hL hy.1 hy.2) (sq_nonneg _)
 have vp(y:ℝ)(hy:y∈Icc (0:ℝ) T):0≤v y:=mul_nonneg (mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg hy.1 lp.le) ((div_le_iff₀ lp).mpr hy.2))) (sq_nonneg _)
 have mid':(∫y in (50:ℝ)..T-50,v y)≤∫y in (0:ℝ)..T,v y:=by
   apply intervalIntegral.integral_mono_interval (by norm_num) (by linarith only[T0]) (by linarith) _ (vc.intervalIntegrable ..)
   filter_upwards[ae_restrict_mem (μ:=volume) measurableSet_Ioc] with y hy
   exact vp y ⟨hy.1.le,hy.2⟩
 have sum1:=intervalIntegral.integral_add_adjacent_intervals (uc.intervalIntegrable (μ:=volume) 0 50) (uc.intervalIntegrable _ (T-50))
 have sum2:=intervalIntegral.integral_add_adjacent_intervals (uc.intervalIntegrable (μ:=volume) 0 (T-50)) (uc.intervalIntegrable _ T)
 change E≤22/1000*∫y in (0:ℝ)..T,v y
 change _+_=E at sum2
 linarith only[ep,left,right,mid,mid',sum1,sum2]
#print axioms scalar_unweighted
end
end SphericalDesigns.Mask.Tail

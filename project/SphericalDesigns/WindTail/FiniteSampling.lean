import SphericalDesigns.WindTail.PhysicalSkip
import SphericalDesigns.WindMasks.Signals
namespace SphericalDesigns.Construction.Window
open Real Finset SphericalDesigns.Mask SphericalDesigns.Wind MeridianFourier
noncomputable section
set_option maxHeartbeats 500000
lemma profile_in_modes(b:Bool){L n:ℕ}(nL:n≤L)(A:ℕ→ℝ):
 ∃Q:Frequencies L→ℂ,∀y,modeFun Q y=(profile b L n A y:ℂ):=by
 let f:ℝ→ℝ:=∑j∈range n,A j•phi b j
 have H:f∈band L:=(band L).sum_mem (fun j hj=>(band L).smul_mem (A j) (generator_band ((mem_range.mp hj).le.trans nL) b))
 obtain ⟨Q,hQ⟩:=H
 refine ⟨Q,fun y=>?_⟩
 rw[hQ];apply congrArg Complex.ofReal
 simp only[f,profile,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,phi,Int.cast_natCast]
 apply sum_congr rfl;intro j _;congr 2;ring
lemma uniform_grid_upper {L M:ℕ}[NeZero M](lp:0<L)(lm:L<M)(A:Frequencies L→ℂ)(u:ℝ):
 mesh L M*(∑j:ZMod M,‖modeFun A ((j.val:ℝ)*mesh L M+u)‖^2) ≤2*(∫y in (0:ℝ)..Tperiod L,‖modeFun A y‖^2):=by
 let C:=fun i:Frequencies L=>A i*Xchar (valK i) u
 have vals(j:ZMod M):gridValue C j=modeFun A ((j.val:ℝ)*mesh L M+u):=by
   apply sum_congr rfl;intro i _;rw[base_sample lp];simp only[C,Xchar,Complex.ofReal_add,mul_add,Complex.exp_add];ring
 have N(i:Frequencies L):‖C i‖=‖A i‖:=by
   dsimp[C,Xchar];rw[norm_mul,show (valK i:ℂ)*Complex.I*(u:ℂ)=((valK i*u:ℝ):ℂ)*Complex.I by push_cast;ring,Complex.norm_exp_ofReal_mul_I,mul_one]
 have S:=spectral_cap (M:=M) lm C
 simp_rw[vals,N] at S
 rw[exact_L2 lp]
 have mp:0<(M:ℝ):=by exact_mod_cast lp.trans lm
 have hp:0≤mesh L M:=by unfold mesh Tperiod;positivity
 apply (mul_le_mul_of_nonneg_left S hp).trans_eq
 unfold mesh;field_simp <;>ring
lemma profile_reflect (b:Bool){L n:ℕ}(l:0<L)(A:ℕ→ℝ)(y:ℝ):
 (profile b L n A (Tperiod L-y))^2=(profile b L n A y)^2:=by
 have e(j:ℕ):((j:ℝ)/L)*(Tperiod L-y)=(j:ℝ)*(2*π)-((j:ℝ)/L)*y:=by unfold Tperiod;field_simp <;>ring
 cases b <;>simp only[profile,e,wave,Bool.false_eq_true,ite_false,ite_true,cos_nat_mul_two_pi_sub,sin_nat_mul_two_pi_sub,mul_neg,Finset.sum_neg_distrib,neg_sq]
theorem single_period_bound (b:Bool){L M n:ℕ}[NeZero M](lp:0<L)(lm:L<M)(nL:n≤L)(A:ℕ→ℝ)(c:ℝ):
 mesh L M*(∑j:ZMod M,(profile b L n A (j.val*mesh L M+c))^2)≤4*(∫y in (0:ℝ)..π*L,(profile b L n A y)^2):=by
 obtain ⟨Q,hQ⟩:=profile_in_modes b nL A
 have H:=uniform_grid_upper lp lm Q c
 simp_rw[hQ,Complex.norm_real,Real.norm_eq_abs,sq_abs] at H
 let p:=fun y=>(profile b L n A y)^2
 let P:=π*L
 have T:Tperiod L=P+P:=by dsimp[Tperiod,P];ring
 have intP:(∫y in P..Tperiod L,p y)=∫y in (0:ℝ)..P,p y:=by
   have s:=intervalIntegral.integral_comp_sub_left (a:=(0:ℝ)) (b:=P) p (Tperiod L)
   simp only[sub_zero,T,add_sub_cancel_right] at s
   rw[←T] at s
   have E: (fun y=>p (Tperiod L-y))=p:=funext (fun y=>profile_reflect b lp A y)
   rw[E] at s;exact s.symm
 have cc:Continuous p:=(cont_profile ..).pow _
 have add:=intervalIntegral.integral_add_adjacent_intervals (cc.intervalIntegrable (μ:=MeasureTheory.volume) (0:ℝ) P) (cc.intervalIntegrable (μ:=MeasureTheory.volume) P (Tperiod L))
 rw[intP] at add
 change _≤2*(∫y in (0:ℝ)..Tperiod L,p y) at H
 change _≤4*(∫y in (0:ℝ)..P,p y)
 linarith only[H,add]
#print axioms single_period_bound
end
end SphericalDesigns.Construction.Window

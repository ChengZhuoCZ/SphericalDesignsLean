import SphericalDesigns.WindTail.LocalPacket
namespace SphericalDesigns.Construction.Window
open Real Set Finset MeasureTheory Sampling MeridianFourier
noncomputable section
set_option maxHeartbeats 1500000
def combPacket(b:Bool)(f g:ℂ):ℂ:=if b then (f-g)/(2*Complex.I) else (f+g)/2
lemma comb_wave(b:Bool)(x:ℝ):combPacket b (phase x) (phase (-x))=(wave b x:ℂ):=by
 rw[phase_cis,phase_cis];cases b <;>apply Complex.ext <;>simp [combPacket,wave,cis,Complex.div_re,Complex.div_im,Complex.normSq_apply,←Complex.ofReal_sin,←Complex.ofReal_cos] <;>try ring
def spectralProfile(b:Bool)(L n:ℕ)(A:ℕ→ℝ)(z x:ℝ):ℂ:=
 ∑j∈range n,(A j:ℂ)*combPacket b (carrierWindow ((j:ℝ)/L) z x) (carrierWindow (-((j:ℝ)/L)) z x)
lemma spectral_cont(b:Bool)(L n:ℕ)(A:ℕ→ℝ)(z:ℝ):Continuous (spectralProfile b L n A z):=by
 apply continuous_finset_sum;intro j _;apply continuous_const.mul
 cases b <;>simp only[combPacket,Bool.false_eq_true,ite_false,ite_true]
 · exact ((carrier_cont ..).add (carrier_cont ..)).div_const _
 · exact ((carrier_cont ..).sub (carrier_cont ..)).div_const _
lemma spectral_support {a:ℝ}(support:1+speed≤a)(b:Bool){n L:ℕ}(hl:0<L)(nL:n≤L)(A:ℕ→ℝ)(z x:ℝ)(out:a≤|x|):
 spectralProfile b L n A z x=0:=by
 apply sum_eq_zero;intro j hj
 have jp:0≤(j:ℝ)/L:=by positivity
 have ju:(j:ℝ)/L≤1:=(div_le_one (by exact_mod_cast hl)).2 (by exact_mod_cast ((mem_range.mp hj).le.trans nL))
 have v(t:ℝ)(u:|t|≤1):speed≤|x-t|:=by
  have tri:=abs_sub_abs_le_abs_sub x t
  linarith only[support,out,u,tri,neg_abs_le (|x|-|t|),le_abs_self (|x|-|t|)]
 rw[carrier_zero _ _ _ (v _ (by simpa [abs_of_nonneg jp] using ju)),carrier_zero _ _ _ (v _ (by simpa [abs_of_nonneg jp] using ju))]
 cases b <;>simp[combPacket]
lemma packet_comb {a:ℝ}(F G:ℝ→ℂ)(cf:Continuous F)(cg:Continuous G)(b:Bool)(y:ℝ):
 packet a (fun x=>combPacket b (F x) (G x)) y=combPacket b (packet a F y) (packet a G y):=by
 let f:=osc F y;let g:=osc G y
 have ef:osc (fun x=>combPacket b (F x) (G x)) y=fun x=>combPacket b (f x) (g x):=by
   funext x;cases b <;> dsimp[combPacket,osc,f,g] <;>ring
 unfold packet;rw[ef];cases b <;>simp only[combPacket,Bool.false_eq_true,ite_false,ite_true,intervalIntegral.integral_div]
 · rw[intervalIntegral.integral_add ((osc_cont cf y).intervalIntegrable ..) ((osc_cont cg y).intervalIntegrable ..)]
 · rw[intervalIntegral.integral_sub ((osc_cont cf y).intervalIntegrable ..) ((osc_cont cg y).intervalIntegrable ..)]
theorem windowed_profile {a:ℝ}(support:1+speed≤a)(b:Bool){L n:ℕ}(hl:0<L)(nL:n≤L)(A:ℕ→ℝ)(z y:ℝ):
 packet a (spectralProfile b L n A z) y=(profile b L n A y:ℂ)*(K (y-z):ℂ):=by
 let C:=fun (j:ℕ)(x:ℝ)=>combPacket b (carrierWindow ((j:ℝ)/L) z x) (carrierWindow (-((j:ℝ)/L)) z x)
 have cc(j:ℕ):Continuous (C j):=by
   cases b <;>simp only[C,combPacket,Bool.false_eq_true,ite_false,ite_true]
   · exact ((carrier_cont ..).add (carrier_cont ..)).div_const _
   · exact ((carrier_cont ..).sub (carrier_cont ..)).div_const _
 have e:osc (spectralProfile b L n A z) y=fun x=>∑j∈range n,(A j:ℂ)*osc (C j) y x:=by
   funext x;simp only[osc,spectralProfile,C,Finset.sum_mul];apply sum_congr rfl;intro j _;ring
 unfold packet;rw[e,intervalIntegral.integral_finset_sum (fun j _=>(continuous_const.mul (osc_cont (cc j) y)).intervalIntegrable ..)]
 simp only[profile,Complex.ofReal_sum,Complex.ofReal_mul,Finset.sum_mul,intervalIntegral.integral_const_mul]
 apply sum_congr rfl;intro j hj
 let u:ℝ:=(j:ℝ)/L
 have p:0≤u:=by dsimp[u];positivity
 have q:u≤1:=(div_le_one (by exact_mod_cast hl)).2 (by exact_mod_cast ((mem_range.mp hj).le.trans nL))
 change (A j:ℂ)*packet a (C j) y=_;dsimp only[C]
 rw[packet_comb _ _ (carrier_cont ..) (carrier_cont ..),inverse_carrier (show |u|+speed≤a by rw[abs_of_nonneg p];linarith only[q,support]),
    inverse_carrier (show |-u|+speed≤a by rw[abs_neg,abs_of_nonneg p];linarith only[q,support])]
 change (A j:ℂ)*combPacket b (phase (u*y)*_) (phase (-u*y)*_)=(A j:ℂ)*_ *_
 rw[neg_mul,←comb_wave];cases b <;>dsimp[combPacket] <;>ring
#print axioms windowed_profile
end
end SphericalDesigns.Construction.Window

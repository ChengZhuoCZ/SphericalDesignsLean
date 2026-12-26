import SphericalDesigns.WindowNormalization
import SphericalDesigns.WindTail.ScalarProfile
namespace SphericalDesigns.Construction.Window
open Real Set Finset MeasureTheory Sampling
noncomputable section
set_option maxHeartbeats 1050000
/-- Translate and modulate the exact paper window in frequency. All width
and normalization factors are retained. Its inverse integral is exactly K,
not a numerical Fourier inversion. -/
def carrierWindow (u z x:ℝ):ℂ:=
 ((1/(speed*sqrt Z):ℝ):ℂ)*spectralWindow ((x-u)/speed)*phase (-(x-u)*z)
lemma carrier_cont(u z:ℝ):Continuous (carrierWindow u z):=by
 unfold carrierWindow;apply Continuous.mul
 · apply continuous_const.mul;exact window_cont.comp ((continuous_id.sub continuous_const).div_const _)
 · unfold phase;fun_prop
lemma carrier_zero (u z x:ℝ)(out:speed≤|x-u|):carrierWindow u z x=0:=by
 have sp:0<speed:=by norm_num[speed]
 have q:1≤|(x-u)/speed|:=by rw[abs_div,abs_of_pos sp];exact (one_le_div sp).2 out
 simp[carrierWindow,window_zero q]
lemma crop_packet {A B:ℝ}(al:A≤-1)(bl:1≤B)(v:ℝ):
 (∫s in A..B,osc spectralWindow v s)=(k v:ℂ):=by
 have full(a b:ℝ)(lo:a≤-1)(hi:1≤b):
  (∫s in a..b,osc spectralWindow v s)=∫s:ℝ,osc spectralWindow v s:=by
   apply intervalIntegral.integral_eq_integral_of_support_subset
   intro x hx
   have small: |x|<1:=by by_contra! out;exact hx (by simp[osc,window_zero out])
   obtain ⟨x0,x1⟩:=abs_lt.mp small;exact ⟨lo.trans_lt x0,x1.le.trans hi⟩
 rw[←packet_window]
 change _=∫s in (-2:ℝ)..2,osc spectralWindow v s
 rw[full _ _ al bl,full _ _ (by norm_num) (by norm_num)]
theorem inverse_carrier {a u:ℝ}(ad:|u|+speed≤a)(z y:ℝ):
 packet a (carrierWindow u z) y=phase (u*y)*(K (y-z):ℂ):=by
 have sp:0<speed:=by norm_num[speed]
 have zp:0<sqrt Z:=sqrt_pos.mpr (by linarith only[Z_gt])
 let c:ℂ:=((1/(speed*sqrt Z):ℝ):ℂ)*phase (u*y)
 let f:=osc spectralWindow (speed*(y-z))
 have e:osc (carrierWindow u z) y=fun x=>c*f ((x-u)/speed):=by
  funext x;dsimp only[osc,carrierWindow,c,f]
  have H:phase (-(x-u)*z)*phase (x*y)=phase (u*y)*phase (((x-u)/speed)*(speed*(y-z))):=by
   rw[←phase_add,←phase_add];congr 1;field_simp[sp.ne'] <;>ring
  linear_combination ((1/(speed*sqrt Z):ℝ):ℂ)*spectralWindow ((x-u)/speed)*H
 have lo:(-a-u)/speed≤-1:=(div_le_iff₀ sp).2 (by linarith only[ad,neg_abs_le u])
 have hi:1≤(a-u)/speed:=(le_div_iff₀ sp).2 (by linarith only[ad,le_abs_self u])
 unfold packet;rw[e,intervalIntegral.integral_const_mul]
 have S:(∫x in -a..a,f ((x-u)/speed))= (speed:ℝ) • (k (speed*(y-z)):ℂ):=by
  rw[intervalIntegral.integral_comp_sub_right (fun v=>f (v/speed)),intervalIntegral.integral_comp_div f sp.ne']
  exact congrArg ((speed:ℝ) • ·) (crop_packet lo hi _)
 rw[S];dsimp[c,K];simp only[Complex.real_smul,Complex.ofReal_div,Complex.ofReal_mul,Complex.ofReal_one]
 have sn:(speed:ℂ)≠0:=by exact_mod_cast sp.ne'
 have zn:(sqrt Z:ℂ)≠0:=by exact_mod_cast zp.ne'
 field_simp[sn,zn]
#print axioms inverse_carrier
end
end SphericalDesigns.Construction.Window

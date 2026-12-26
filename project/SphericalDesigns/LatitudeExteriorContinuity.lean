import SphericalDesigns.LatitudeMomentBand
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1700000
theorem rc_le_one (v:ℝ):|rc v|≤1:=by
 have hd:(∫x in -D..D,dens x)=1:=by simpa only[mom,pow_zero,mul_one] using mom_zero
 unfold rc;rw[←Real.norm_eq_abs,←hd]
 apply intervalIntegral.norm_integral_le_of_norm_le (by linarith[dpos]) _ (dens_ct.intervalIntegrable ..)
 apply Filter.Eventually.of_forall;intro x hx
 have h:=dens_pos (show x∈Set.Icc (-D) D from ⟨hx.1.le,hx.2⟩)
 rw[Real.norm_eq_abs,abs_mul,abs_of_nonneg h]
 simpa only[mul_one] using mul_le_mul_of_nonneg_left (abs_cos_le_one _) h
def denMajor (j:ℕ):ℝ:=2+6*(j:ℝ)
def deltaMajor(j:ℕ):ℝ:=D/(denMajor j)+(1/(denMajor j)^2)
lemma den_pos(j:ℕ):0<denMajor j:=by unfold denMajor;positivity
lemma far_j(j:ℕ)(s:ℝ)(bs:|s|≤106/100):denMajor j≤|ν (-(j:ℤ)-1) (-π+s)|:=by
 have e:ν (-(j:ℤ)-1) (-π+s)=(2*(j:ℝ)+1)*π+s:=by unfold ν;push_cast;ring
 have hs:=abs_le.mp bs
 have half:3.06<π:=by linarith[pi_gt_d6]
 have h:3.06*(2*(j:ℝ)+1)≤π*(2*j+1):=mul_le_mul_of_nonneg_right half.le (by positivity)
 rw[e];apply le_trans _ (le_abs_self _);unfold denMajor;nlinarith only[h,hs.1,Nat.cast_nonneg (α:=ℝ) j]
lemma H_size (j:ℕ)(s:ℝ)(bs:|s|≤106/100):|H s (-(j:ℤ)-1)|≤1/(denMajor j):=by
 unfold H;rw[abs_div];exact div_le_div₀ (by norm_num) (rc_le_one _) (den_pos j) (far_j j s bs)
lemma H_diff(j:ℕ)(s t:ℝ)(bs:|s|≤106/100)(bt:|t|≤106/100):
 |H s (-(j:ℤ)-1)-H t (-(j:ℤ)-1)|≤deltaMajor j * |s-t|:=by
 let v:=ν (-(j:ℤ)-1) (-π+s);let w:=ν (-(j:ℤ)-1) (-π+t)
 have vp:denMajor j≤|v|:=far_j j _ bs
 have wp:denMajor j≤|w|:=far_j j _ bt
 have nz:v≠0:=abs_pos.mp (lt_of_lt_of_le (den_pos j) vp)
 have nw:w≠0:=abs_pos.mp (lt_of_lt_of_le (den_pos j) wp)
 have eq:v-w=s-t:=by dsimp[v,w,ν];ring
 have L:=lipschitz_rc v w;rw[eq] at L
 have e:rc v/v-rc w/w=(rc v-rc w)/v-(rc w*(v-w))/(v*w):=by field_simp;ring
 change |rc v/v-rc w/w|≤_
 rw[e];apply (abs_sub ..).trans
 rw[abs_div,abs_div,abs_mul,abs_mul,eq]
 have dl:denMajor j*denMajor j≤|v| * |w|:=mul_le_mul vp wp (den_pos _).le (abs_nonneg _)
 calc
  _ ≤ (|s-t| * D)/(denMajor j)+(1 * |s-t|)/(denMajor j*denMajor j) := add_le_add
    (div_le_div₀ (mul_nonneg (abs_nonneg _) dpos.le) L (den_pos _) vp)
    (div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_right (rc_le_one w) (abs_nonneg _)) (mul_pos (den_pos _) (den_pos _)) dl)
  _ = _:=by unfold deltaMajor;ring
#print axioms H_diff
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic

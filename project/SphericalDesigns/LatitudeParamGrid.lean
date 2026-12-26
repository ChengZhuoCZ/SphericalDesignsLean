import SphericalDesigns.LatitudeParamFourier
import SphericalDesigns.LatitudeMassDFT
namespace SphericalDesigns.Construction.BoxFFT.Param
open Real Complex Finset
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1600000
abbrev Node:=Fin 1024
def u(j:Node):ℝ:= (centered j.val:ℚ)
def share(side:Bool)(x:ℝ):ℝ:=if side then Latitude.blend x else 1-Latitude.blend x
def bend(side:Bool)(x:ℝ):ℝ:=if side then x-1/2 else x+1/2
lemma share_bound (side:Bool)(x:ℝ):0≤share side x ∧ share side x≤1:=by
 have b:=Latitude.step_range (10*x+1/2);change 0≤Latitude.blend x ∧ Latitude.blend x≤1 at b
 cases side <;>simp[share] <;> constructor <;>linarith[b.1,b.2]
lemma bend_bound (side:Bool)(j:Node)(nz:share side (u j)≠0):|bend side (u j)|≤55/100:=by
 obtain ⟨lo,hi⟩:=cent_rng j.isLt; change -(1/2:ℝ)≤u j at lo;change u j≤1/2 at hi
 cases side
 · have q:u j<1/20:=by by_contra! h;exact nz (by simp[share,Latitude.blend_high h])
   simp only[bend,Bool.false_eq_true,ite_false];apply abs_le.mpr;constructor <;>linarith
 · have q:-(1/20)<u j:=by by_contra! h;exact nz (by simp[share,Latitude.blend_low h])
   simp only[bend,ite_true];apply abs_le.mpr;constructor <;>linarith
def osc(k:ℕ)(j:Node):ℂ:=phiP (u j)*(w 10^(k*j.val))
lemma osc_norm(k:ℕ)(j:Node):‖osc k j‖=1:=by
 unfold osc phiP;rw[norm_mul,norm_pow]
 have rw0:‖w 10‖=1:=by
  rw[w,norm_inv];have e:‖root (2^10)‖=1:=(Complex.isPrimitiveRoot_exp (2^10) (by positivity)).norm'_eq_one (by positivity)
  rw[e,inv_one]
 rw[rw0,one_pow,mul_one];simpa only[Complex.ofReal_neg] using Complex.norm_exp_ofReal_mul_I (-(π*u j))
def weighted (k:ℕ)(p:Bool×Node):ℂ:=
 let v:ℝ:=(if p.1 then 1 else -1)*(share p.1 (u p.2))/1024
 (v:ℂ)*osc k p.2
lemma weighted_nonzero {k:ℕ}{p:Bool×Node}(nz:weighted k p≠0):share p.1 (u p.2)≠0:=by
 intro h;apply nz;simp[weighted,h]
lemma exact_weight(k:ℕ)(p:Bool×Node):‖weighted k p‖=share p.1 (u p.2)/1024:=by
 unfold weighted;rw[norm_mul,osc_norm,mul_one,Complex.norm_real,Real.norm_eq_abs,abs_div,abs_mul]
 rw[abs_of_nonneg (share_bound ..).1];cases p.1 <;>norm_num
lemma totalWeight(k:ℕ):∑p:Bool×Node,‖weighted k p‖=1:=by
 simp only[exact_weight,Fintype.sum_prod_type,Fintype.sum_bool,share]
 rw[←Finset.sum_add_distrib]; simp only[Bool.false_eq_true,ite_false,ite_true]
 trans ∑_:Node,(1/1024:ℝ)
 · apply Finset.sum_congr rfl;intro j _;ring
 · simp only[Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul];norm_num
def transArg (fixed:Bool)(p:Bool×Node):ℝ:=if fixed then 1/2 else bend p.1 (u p.2)
/-- Centered-grid projected derivative enclosures are valid on every real
parameter in each of the twenty-six boxes, not just the fifty rational ratios. -/
theorem exterior_batch_bound (s fixed:Bool)(k:ℕ)(a0 δ ξ:ℝ)(pd:0≤δ)(pe:|ξ|≤1):
 ‖waveSum s (a0+ξ*δ) (transArg fixed) (weighted k) - block s 0 a0 δ (transArg fixed) (weighted k)‖ ≤
 ((55/100)*δ)^5/120+∑l∈range 4,‖block s (l+1) a0 δ (transArg fixed) (weighted k)‖:=by
 rw[←one_mul (((55/100)*δ)^5/120)];rw[←totalWeight k,←mul_div_assoc]
 apply fivedft s a0 δ ξ _ _ pd pe
 intro p h;cases fixed
 · exact bend_bound p.1 p.2 (weighted_nonzero h)
 · norm_num[transArg]
end
end SphericalDesigns.Construction.BoxFFT.Param

import SphericalDesigns.LatitudeTauSeries
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset Set MeasureTheory
noncomputable section
set_option maxHeartbeats 500000
set_option maxRecDepth 10000
lemma blended_ct{f:ℝ→ℂ}(cf:Continuous f):Continuous (Operator.blendF f):=by
 unfold Operator.blendF;have h:Continuous blend:=blend_smooth.continuous;fun_prop
lemma phys_bound {f g:ℝ→ℂ}(cf:Continuous f)(cg:Continuous g)(k:ℤ){b:ℝ}
 (bound:∀x∈Icc (-(1/2):ℝ) (3/2),‖f x-g x‖≤b):
 ‖Operator.physCoeff f k-Operator.physCoeff g k‖≤b:=by
 unfold Operator.physCoeff Operator.coeff coef
 rw[←intervalIntegral.integral_sub ((blended_ct cf).mul (phase_cont _)|>.intervalIntegrable ..)
   ((blended_ct cg).mul (phase_cont _)|>.intervalIntegrable ..)]
 calc
  _ ≤ ∫_x in (-(1/2):ℝ)..(1/2),b:=by
   apply intervalIntegral.norm_integral_le_of_norm_le (by norm_num) _ (continuous_const.intervalIntegrable ..)
   apply Filter.Eventually.of_forall;intro x hx
   have hx':x∈Icc (-(1/2):ℝ) (3/2):=⟨hx.1.le,by linarith[hx.2]⟩
   have hx'':x+1∈Icc (-(1/2):ℝ) (3/2):=⟨by linarith[hx.1],by linarith[hx.2]⟩
   rw[←sub_mul,norm_mul,phase_norm,mul_one]
   convert blend_norm (step_range (10*x+1/2)) (bound x hx') (bound (x+1) hx'') using 2
   unfold Operator.blendF blend;push_cast;ring
  _ = _:=by simp;ring
def txP(n:ℕ)(v z y w x:ℝ):ℂ:=W z (y-w)*(∑j∈range n,tauWeight j*P j y (v+z) x)
def avgWP(n:ℕ)(v z y w:ℝ)(k:ℤ):ℂ:=W z (y-w)*(∑j∈range n,tauWeight j*gradChar j y k (v+z))
lemma txP_ct(n:ℕ)(v z y w:ℝ):Continuous (txP n v z y w):=by
 apply continuous_const.mul;exact continuous_finset_sum _ (fun j _=>continuous_const.mul (p_cont ..))
lemma eq_txP(n:ℕ)(v z y w x:ℝ):
 txP n v z y w x=tauPoly n (x-y)*W v (x-y)*W z (x-w):=by
 unfold txP tauPoly;rw[mul_sum,sum_mul,sum_mul];apply sum_congr rfl;intro j _
 unfold tauWeight P tauAmp
 rw[show x-w=(y-w)+(x-y) by ring,w_add,←w_freq]
 have am:(((2*π*(x-y):ℝ):ℂ)*I) = (2*(π:ℂ))*(I*((x-y:ℝ):ℂ)):=by push_cast;ring
 rw[am,mul_pow];ring
lemma error_tx(n:ℕ)(v z y w x:ℝ)(hn:n=64)(hy:|x-y|≤3/2):‖tx v z y w x-txP n v z y w x‖≤1/10^24:=by
 subst n;rw[eq_txP,tx,←sub_mul,←sub_mul,norm_mul,norm_mul,w_norm,w_norm,mul_one,mul_one];exact tau_poly_error _ hy
lemma fourierP(n:ℕ)(v z y w:ℝ)(k:ℤ): Operator.physCoeff (txP n v z y w) k=avgWP n v z y w k:=by
 have s:Operator.physCoeff (fun x=>∑j∈range n,tauWeight j*P j y (v+z) x) k=
   ∑j∈range n,tauWeight j*gradChar j y k (v+z):=by
  induction n with
  | zero=>simp[Operator.physCoeff,Operator.coeff,coef,Operator.blendF]
  | succ n ih=>
    simp only[sum_range_succ]
    rw[physical_add _ (continuous_finset_sum _ (fun j _=>continuous_const.mul (p_cont ..))) (continuous_const.mul (p_cont ..)),ih,physical_scale]
    unfold gradChar;rw[parameter_moment];rfl
 unfold txP avgWP;rw[physical_scale,s]
/-- All true frequencies of all source summands at either actual shift are uniformly
approximated by the same 64 parameter jets (no frequency quadrature). -/
theorem avgWP_error(v z y w:ℝ)(k:ℤ)(hy:y=0 ∨ y=1):
 ‖avgW v z y w k-avgWP 64 v z y w k‖≤1/10^24:=by
 rw[←tx_coeff,←fourierP];apply phys_bound (tx_ct ..) (txP_ct ..)
 intro x hx;apply error_tx _ _ _ _ _ _ rfl;rcases hy with rfl|rfl <;> apply abs_le.mpr <;> constructor <;> linarith [hx.1,hx.2]
#print axioms avgWP_error
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic

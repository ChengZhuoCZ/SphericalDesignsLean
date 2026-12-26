import SphericalDesigns.LatitudeCharacteristic
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Set MeasureTheory Finset
noncomputable section
set_option maxHeartbeats 2200000
def D:ℝ:=1/20
def C0:ℝ:=162249360*100^11
def dens(x:ℝ):ℝ:=C0*(D^2-x^2)^11
lemma dpos : 0<D:=by norm_num[D]
lemma dens_ct : Continuous dens:=by unfold dens;fun_prop
lemma interior_density : Set.EqOn (deriv blend) dens (Icc (-D) D):=by
 have e:Set.EqOn (deriv blend) dens (Ioo (-D) D):=by
  intro x hx
  have v:=w_source 0 hx.1 hx.2
  rw[iteratedDeriv_one] at v
  rw[←v];simp only[zero_add,wR,pow_one,Beta.zero_eq];unfold betaDensity dens C0 D;ring
 rw[←closure_Ioo (by linarith[dpos] : -D≠D)]
 exact e.closure bdiff dens_ct
lemma left_zero :Set.EqOn (deriv blend) (fun _=>0) (Iic (-D)):=by
 have h:Set.EqOn (deriv blend) (fun _=>0) (Iio (-D)):=by
  intro x hx;show deriv blend x=0
  apply HasDerivAt.deriv;apply (hasDerivAt_const x (0:ℝ)).congr_of_eventuallyEq
  filter_upwards[gt_mem_nhds hx] with y hy;exact blend_low hy.le
 rw[←closure_Iio];exact h.closure bdiff continuous_const
lemma right_zero :Set.EqOn (deriv blend) (fun _=>0) (Ici D):=by
 have h:Set.EqOn (deriv blend) (fun _=>0) (Ioi D):=by
  intro x hx;show deriv blend x=0
  apply HasDerivAt.deriv;apply (hasDerivAt_const x (1:ℝ)).congr_of_eventuallyEq
  filter_upwards[lt_mem_nhds hx] with y hy;exact blend_high hy.le
 rw[←closure_Ioi];exact h.closure bdiff continuous_const
theorem compact_char(s:ℝ):bchar s=∫x in (-D)..D,(dens x:ℂ)*W s x:=by
 let f:=fun x:ℝ=>((deriv blend x:ℝ):ℂ)*W s x
 have ct:Continuous f:=(Complex.continuous_ofReal.comp bdiff).mul (w_cont _)
 have lo:(∫x in (-(1/2:ℝ))..(-D),f x)=0:=by
  convert intervalIntegral.integral_zero (a:=-(1/2:ℝ)) (b:= -D) (E:=ℂ) using 1
  apply intervalIntegral.integral_congr;intro x hx;rw[Set.uIcc_of_le (by norm_num[D] : -(1/2:ℝ)≤ -D)] at hx
  dsimp[f];rw[left_zero hx.2];simp
 have hi:(∫x in D..(1/2:ℝ),f x)=0:=by
  convert intervalIntegral.integral_zero (a:=D) (b:=1/2) (E:=ℂ) using 1
  apply intervalIntegral.integral_congr;intro x hx;rw[Set.uIcc_of_le (by norm_num[D] : D≤(1/2:ℝ))] at hx
  dsimp[f];rw[right_zero hx.1];simp
 change (∫x in (-(1/2:ℝ))..(1/2), f x)=_
 rw[←intervalIntegral.integral_add_adjacent_intervals (ct.intervalIntegrable (-(1/2)) D) (ct.intervalIntegrable D (1/2)),
    ←intervalIntegral.integral_add_adjacent_intervals (ct.intervalIntegrable (-(1/2)) (-D)) (ct.intervalIntegrable (-D) D),lo,hi,zero_add,add_zero]
 apply intervalIntegral.integral_congr;intro x hx
 rw[Set.uIcc_of_le (by linarith[dpos] : -D≤D)] at hx;unfold f;rw[interior_density hx]
def mom(n:ℕ):ℝ:=∫x in (-D)..D,dens x*x^n
lemma mom_zero:mom 0=1:=by
 have h:=compact_char 0
 simp only[bchar_zero,W,Complex.ofReal_zero,zero_mul,Complex.exp_zero,mul_one] at h
 unfold mom;simp only[pow_zero,mul_one]
 rw[←Complex.ofReal_inj,Complex.ofReal_one,←intervalIntegral.integral_ofReal];exact h.symm
lemma odd (n:ℕ):mom (2*n+1)=0:=by
 let f:=fun x:ℝ=>dens x*x^(2*n+1)
 have neg:∀x:ℝ,f (-x)= -f x:=by intro x;unfold f dens;rw[pow_succ (-x) (2*n),pow_succ x (2*n),pow_mul,pow_mul];ring
 have h:=intervalIntegral.integral_comp_neg (a:= -D) (b:=D) f
 rw[neg_neg] at h;simp only[neg,intervalIntegral.integral_neg] at h
 change (∫x in -D..D,f x)=0;linarith
/-- The central-moment recurrence in *physical* units, avoiding the alternating
binomial expansion of the Beta density for high Fourier frequencies. -/
theorem recurrence(n:ℕ):(n+25:ℝ)*mom (n+2)=(n+1:ℝ)*D^2*mom n:=by
 let f:=fun x:ℝ=>C0*x^(n+1)*(D^2-x^2)^12
 let g:=fun x:ℝ=>(n+1:ℝ)*D^2*(dens x*x^n)-(n+25:ℝ)*(dens x*x^(n+2))
 have d(x:ℝ):HasDerivAt f (g x) x:=by
  unfold f g dens
  convert ((((hasDerivAt_id x).pow (n+1)).const_mul C0).mul
    (((hasDerivAt_const x (D^2)).sub ((hasDerivAt_id x).pow 2)).pow 12)) using 1
  simp only[Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one,Nat.cast_ofNat,Pi.pow_apply,Pi.sub_apply,Pi.mul_apply,id_eq,mul_one]
  rw[pow_succ x (n+1),pow_succ x n];ring
 have z:Continuous g:=by unfold g dens;fun_prop
 have h:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a:= -D) (b:=D) (fun x _=>d x) (z.intervalIntegrable ..)
 have fz:f D=0 ∧ f (-D)=0:=by unfold f;constructor <;>ring
 rw[fz.1,fz.2,sub_self] at h
 have c(i:ℕ):Continuous (fun x:ℝ=>dens x*x^i):=dens_ct.mul (continuous_id.pow _)
 unfold g at h
 rw[intervalIntegral.integral_sub ((continuous_const.mul (c n)).intervalIntegrable ..) ((continuous_const.mul (c (n+2))).intervalIntegrable ..),
   intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul] at h
 unfold mom;linear_combination -h
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic

import SphericalDesigns.LegendreOrthogonality
import SphericalDesigns.SmallLegendre
open MeasureTheory
open scoped Interval
namespace SphericalDesigns.Polar
noncomputable section

lemma radInn_zero_succ (k:ℕ):radInn 0 (k+1) 0=0:=by
  have h:=radInn_step 0 k 0
  have dz (x:ℝ):rawWave 1 0 x=0:=by
    have eq:(rawWave 0 0)=(fun _:ℝ=>1):=funext raw0
    rw[←(rawD 0 0 x).deriv,eq];simp
  have z:radInn 1 (k+1) 0=0:=by simp[radInn,radProd,dz]
  rw[z] at h
  have hp : spec 0=0:=by norm_num [spec]
  rw [hp,sub_zero] at h
  exact (mul_eq_zero.mp h.symm).resolve_left (by unfold spec; positivity)

/-- Bonnet recurrence integrated against P_j, with all scale factors. -/
lemma weighted_bonnet (k j:ℕ):
    ((2*(k:ℝ)+3)*(∫x:ℝ in -1..1,x*radProd 0 (k+1) j x))=
      ((k:ℝ)+2)*radInn 0 (k+2) j+((k:ℝ)+1)*radInn 0 k j:=by
  have e (x:ℝ): (2*(k:ℝ)+3)*(x*radProd 0 (k+1) j x)=
      ((k:ℝ)+2)*radProd 0 (k+2) j x+((k:ℝ)+1)*radProd 0 k j x:=by
    simp only[radProd,W,pow_zero,one_mul]
    have h:=raw_bonnet 0 k x
    norm_num only[Nat.cast_zero,zero_add,mul_zero,zero_mul] at h
    linear_combination -rawWave 0 j x*h
  simp only[radInn,←intervalIntegral.integral_const_mul]
  rw[←intervalIntegral.integral_add ((continuous_const.mul (cont_radProd ..)).intervalIntegrable _ _)
      ((continuous_const.mul (cont_radProd ..)).intervalIntegrable _ _)]
  apply intervalIntegral.integral_congr
  intro x _;exact e x

lemma base_diag (n:ℕ):radInn 0 n n=2/(2*(n:ℝ)+1):=by
  induction n with
  | zero => norm_num[radInn,radProd,W,raw0]
  | succ n ih =>
    cases n with
    | zero =>
      have e:(fun x:ℝ=>radProd 0 1 1 x)=(fun x=>x^2):=by funext x;simp[radProd,W,raw1,sq]
      rw[radInn,e,integral_pow];norm_num
    | succ k =>
      have h1:=weighted_bonnet k (k+2)
      have h2:=weighted_bonnet (k+1) (k+1)
      have z1:radInn 0 k (k+2)=0:=by
        cases k with
        | zero => rw[radInn_comm];exact radInn_zero_succ 1
        | succ a => exact radInn_distinct 0 a _ (by omega)
      have z2:radInn 0 ((k+1)+2) (k+1)=0:=radInn_distinct 0 _ k (by omega)
      have e: (fun x:ℝ=>x*radProd 0 (k+2) (k+1) x)=
          (fun x:ℝ=>x*radProd 0 (k+1) (k+2) x):=by funext x;unfold radProd;ring
      simp only[z1,mul_zero,add_zero] at h1
      simp only[z2,mul_zero,zero_add] at h2
      rw[e,ih] at h2
      push_cast at *
      generalize (∫ x in (-1:ℝ)..1, x*radProd 0 (k+1) (k+2) x)=I at *
      have d : 0<(k:ℝ)+2:=by positivity
      apply (eq_div_iff (by positivity)).mpr
      field_simp at h2
      apply (mul_left_cancel₀ d.ne')
      linear_combination (h2 - (2*(k:ℝ)+5)*h1)

lemma norm_spec_ladder (m k:ℕ):
    (waveNorm (m+1) k)^2*(spec (m+k+1)-spec m)=(waveNorm m (k+1))^2:=by
  simp only [waveNorm_sq,spec]
  rw[show 2*(m+1)+k=(2*m+(k+1))+1 by omega,Nat.factorial_succ (2*m+(k+1)),Nat.factorial_succ k]
  push_cast
  have dg: ((2*m+(k+1)).factorial:ℝ)≠0:=by positivity
  field_simp
  ring

/-- Actual L² norm for every normalized radial associated-Legendre wave:
relative to uniform dz/2, not unnormalized area. -/
theorem normalized_radialL2 (m k:ℕ):
    (waveNorm m k)^2*radInn m (m+k) (m+k)=2:=by
  induction m generalizing k with
  | zero =>
    simp only[zero_add,base_diag,waveNorm_sq,Nat.cast_zero,mul_zero,zero_mul]
    have h:0<(k.factorial:ℝ):=by positivity
    field_simp <;> ring
  | succ m ih =>
    rw[show m+1+k=m+k+1 by omega,radInn_step,←mul_assoc,norm_spec_ladder]
    exact ih (k+1)

end
end SphericalDesigns.Polar

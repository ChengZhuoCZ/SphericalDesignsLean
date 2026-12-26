import SphericalDesigns.LegendreODE
import SphericalDesigns.TangentColumns
import SphericalDesigns.ZonalIntegral
open MeasureTheory
open scoped Interval
namespace SphericalDesigns.Polar
noncomputable section

def W (m:ℕ) (x:ℝ):ℝ:=(1-x^2)^m
def radProd (m n k:ℕ) (x:ℝ):ℝ:=W m x*rawWave m n x*rawWave m k x
def radInn (m n k:ℕ):ℝ:=∫ x:ℝ in -1..1,radProd m n k x
def spec (n:ℕ):ℝ:=(n:ℝ)*(n+1)
def legFlux (m n k:ℕ) (x:ℝ):ℝ:=W (m+1) x*rawWave (m+1) n x*rawWave m k x

lemma cont_radProd (m n k:ℕ):Continuous (radProd m n k):=by
  unfold radProd W rawWave
  exact (((continuous_const.sub (continuous_id.pow 2)).pow m).mul (Polynomial.continuous _)).mul (Polynomial.continuous _)

lemma fluxD (m n k:ℕ)(x:ℝ) :
    HasDerivAt (legFlux m (n+1) k) (radProd (m+1) (n+1) k x-
        (spec (n+1)-spec m)*radProd m (n+1) k x) x:=by
  have dw:=(((((hasDerivAt_id x).pow 2).const_sub (1:ℝ)).pow (m+1)).mul
         (rawD (m+1) (n+1) x)).mul (rawD m k x)
  convert dw using 1
  change radProd (m+1) (n+1) k x-(spec (n+1)-spec m)*radProd m (n+1) k x=_
  simp only [radProd,spec,W,Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one,Pi.mul_apply,Pi.pow_apply,id,
       pow_one,one_mul,mul_one,Nat.reduceSub]
  have ode:=realDegreeODE n m x
  rw[pow_succ (1-x^2) m]
  linear_combination -(1-x^2)^m*rawWave m k x*ode

/-- Integrated derivative ladder with no boundary terms. It applies equally
to distinct degrees and to the true squared norm. -/
theorem radInn_step (m n k:ℕ):
    radInn (m+1) (n+1) k=(spec (n+1)-spec m)*radInn m (n+1) k:=by
  have h:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=(-1:ℝ)) (b:=1)
    (fun x _=>fluxD m n k x)
    (((cont_radProd (m+1) (n+1) k).sub (continuous_const.mul (cont_radProd m (n+1) k))).intervalIntegrable _ _)
  rw[intervalIntegral.integral_sub ((cont_radProd ..).intervalIntegrable _ _)
      ((continuous_const.mul (cont_radProd m (n+1) k)).intervalIntegrable _ _),
      intervalIntegral.integral_const_mul] at h
  norm_num [legFlux,W] at h
  exact sub_eq_zero.mp h

lemma radInn_comm (m n k:ℕ):radInn m n k=radInn m k n:=by
  unfold radInn;congr 1;funext x;unfold radProd;ring

theorem radInn_distinct (m n k:ℕ) (hn:n≠k):radInn m (n+1) (k+1)=0:=by
  have h:=radInn_step m n (k+1)
  rw[radInn_comm (m+1) (n+1) (k+1),radInn_step,radInn_comm m (k+1) (n+1)] at h
  have inj:spec (n+1) ≠spec (k+1):=by
    unfold spec
    have ne:(n+1)*(n+1+1)≠(k+1)*(k+1+1):=by
      rcases lt_or_gt_of_ne hn with lo|hi
      · exact ne_of_lt (Nat.mul_lt_mul_of_lt_of_le (by omega) (by omega) (by omega))
      · exact ne_of_gt (Nat.mul_lt_mul_of_lt_of_le (by omega) (by omega) (by omega))
    exact_mod_cast ne
  exact (mul_eq_zero.mp (show (spec (n+1)-spec (k+1))*radInn m (n+1) (k+1)=0 by linarith)).resolve_left (sub_ne_zero.mpr inj)
end
end SphericalDesigns.Polar

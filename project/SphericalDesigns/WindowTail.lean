import SphericalDesigns.UniformPolar
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
namespace SphericalDesigns.Construction.Window
noncomputable section
open Real MeasureTheory Set
def den (P x:ℝ):ℝ:=x*((x/P)^2-1)*((x/(2*P))^2-1)
def upperTail (P:ℝ)(j:ℕ)(T:ℝ):ℝ:=2*T^(j+1)/(106*(9-(j:ℝ)))*(1/den P ((57/1000)*T))^2

lemma den_positive {P v:ℝ}(hp:0<P)(hv:2*P<v):0<den P v:=by
  have l:(1:ℝ)<v/P:=by rw[one_lt_div hp];linarith
  have r:(1:ℝ)<v/(2*P):=by rw[one_lt_div (by positivity)];exact hv
  dsimp[den]; apply mul_pos (mul_pos (by linarith) (by nlinarith)) (by nlinarith)

/-- The product bound uses the actual fifth-order rational denominator
and is uniform on the *whole* exterior, not only at a finite grid. -/
lemma den_growth {P v k:ℝ}(hp:0<P)(hv:2*P<v)(hk:1≤k):
    k^5*den P v≤den P (k*v):=by
  have l:(1:ℝ)<v/P:=by rw[one_lt_div hp];linarith
  have r:(1:ℝ)<v/(2*P):=by rw[one_lt_div (by positivity)];exact hv
  have lp:0≤(v/P)^2-1:=by nlinarith
  have rp:0≤(v/(2*P))^2-1:=by nlinarith
  have kc:1≤k^2:=by nlinarith
  have q (d:ℝ):k^2*((v/d)^2-1)≤((k*v)/d)^2-1:=by rw[mul_div_assoc];nlinarith only[kc]
  have z:0≤k*v:=mul_nonneg (by linarith) (by linarith)
  calc _=(k*v)*(k^2*((v/P)^2-1))*(k^2*((v/(2*P))^2-1)):=by unfold den;ring
       _≤_:=(mul_le_mul (mul_le_mul_of_nonneg_left (q P) z) (q (2*P)) (mul_nonneg (sq_nonneg _) rp)
         ((mul_nonneg z (le_trans (mul_nonneg (sq_nonneg _) lp) (q P)))))

lemma den_pi_le {P x:ℝ}(hp:π≤P)(hx:2*P<x):den P x≤den π x:=by
  have pp:0<P:=pi_pos.trans_le hp
  have xp:0≤x:=by linarith
  have a:(1:ℝ)<x/P:=by rw[one_lt_div pp];linarith
  have b:(1:ℝ)<x/(2*P):=by rw[one_lt_div (by positivity)];exact hx
  have c:x/P≤x/π:=div_le_div_of_nonneg_left xp pi_pos hp
  have d:x/(2*P)≤x/(2*π):=div_le_div_of_nonneg_left xp (by positivity) (by linarith)
  unfold den
  apply mul_le_mul
  · apply mul_le_mul_of_nonneg_left _ xp;nlinarith
  · nlinarith
  · nlinarith
  · apply mul_nonneg xp;nlinarith

lemma upper_rational (j:ℕ)(hj:j≤1)(T:ℝ)(ht:2*(22/7:ℝ)<(57/1000)*T):
    upperTail π j T≤upperTail (22/7) j T:=by
  have pp:π≤22/7:=by linarith [pi_lt_d6]
  have den0:=den_positive (show (0:ℝ)<22/7 by norm_num) ht
  have c:=den_pi_le pp ht
  have a:(0:ℝ)<T:=by linarith
  have n:0<(9:ℝ)-j:=by exact sub_pos.mpr (by exact_mod_cast (by omega:j<9))
  unfold upperTail
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact (sq_le_sq₀ (one_div_nonneg.mpr (den0.trans_le c).le) (one_div_nonneg.mpr den0.le)).2 (one_div_le_one_div_of_le den0 c)

/-- All four data-driven tail thresholds p.19, with no unchecked numerical approximations. -/
theorem losses :
    1205*upperTail π 0 550+upperTail π 1 550<2/1000000 ∧
    1505*upperTail π 0 230+upperTail π 1 230<21/10000 ∧
    550*upperTail π 0 280+upperTail π 1 280<15/100000 ∧
    upperTail π 1 255<1/1000 ∧ upperTail π 0 130<16/10000:=by
  have pair (T:ℝ)(ht:2*(22/7:ℝ)<57/1000*T):
      upperTail π 0 T≤upperTail (22/7) 0 T ∧ upperTail π 1 T≤upperTail (22/7) 1 T:=
      ⟨upper_rational _ (by decide) _ ht,upper_rational _ (by decide) _ ht⟩
  have a:=pair 550 (by norm_num);have b:=pair 230 (by norm_num);have c:=pair 280 (by norm_num)
  have d:=pair 255 (by norm_num);have e:=pair 130 (by norm_num)
  refine ⟨(add_le_add (mul_le_mul_of_nonneg_left a.1 (by norm_num:(0:ℝ)≤1205)) a.2).trans_lt ?_,
    (add_le_add (mul_le_mul_of_nonneg_left b.1 (by norm_num:(0:ℝ)≤1505)) b.2).trans_lt ?_,
    (add_le_add (mul_le_mul_of_nonneg_left c.1 (by norm_num:(0:ℝ)≤550)) c.2).trans_lt ?_,
    d.2.trans_lt ?_,e.1.trans_lt ?_⟩ <;> norm_num [upperTail,den]
end
end SphericalDesigns.Construction.Window

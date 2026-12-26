import SphericalDesigns.WindowFormula
import SphericalDesigns.WindowTail
namespace SphericalDesigns.Construction.Window
noncomputable section
open Real MeasureTheory Set
def speed : ℝ:=57/1000
def Z :ℝ:=(2*π/speed)*(35/36)
def K (y:ℝ):ℝ:=k (speed*y)/sqrt Z
lemma Z_gt:106<Z:=by unfold Z speed;linarith[pi_gt_d4]
lemma K_continuous:Continuous K:=by unfold K;simp_rw[k_as_five_sincs];fun_prop
lemma K_even (x:ℝ):K (-x)=K x:=by
  unfold K k;congr 2; apply intervalIntegral.integral_congr
  intro s _;simp

private lemma kout {v:ℝ}(hv:2*π<v): |k v|≤1/den π v:=by
  rw[k_formula (by linarith [pi_pos]) (by linarith [pi_pos]) (by linarith [pi_pos]) (by linarith [pi_pos]) (by linarith)]
  have d:=den_positive pi_pos hv
  rw [show v*(1-(v/π)^2)*(1-(v/(2*π))^2)=den π v by unfold den;ring,
    abs_div,abs_of_pos d]
  exact div_le_div_of_nonneg_right (abs_sin_le_one _) d.le

/-- Actual normalized physical window, with a strict fifth-order upper envelope
at every exterior point (not just the four test radii). -/
theorem physical_tail {T y:ℝ}(hv:2*π<speed*T)(hy:T≤y):
    |K y|≤1/(sqrt Z*den π (speed*T))*(T/y)^5:=by
  have sp:0<speed:=by norm_num [speed]
  have t:0<T:=pos_of_mul_pos_right (by linarith[pi_pos]:0<speed*T) sp.le
  have z:0<sqrt Z:=sqrt_pos.mpr (by linarith[Z_gt])
  have yy:=t.trans_le hy
  have d:=den_positive pi_pos hv
  have gr:=den_growth pi_pos hv ((one_le_div t).mpr hy)
  have id:y/T*(speed*T)=speed*y:=by field_simp <;> ring
  rw[id] at gr
  have dy:=kout (lt_of_lt_of_le hv (mul_le_mul_of_nonneg_left hy sp.le))
  rw[K,abs_div,abs_of_pos z]
  calc _ ≤ (1/den π (speed*y))/sqrt Z:=div_le_div_of_nonneg_right dy z.le
      _ ≤ (1/((y/T)^5*den π (speed*T)))/sqrt Z:=
          div_le_div_of_nonneg_right (one_div_le_one_div_of_le (by positivity) gr) z.le
      _ = _:=by field_simp

/-- Expose the exact power-law envelope for its two moments. -/
lemma inv_power (n:ℕ)(hn:1<n){T:ℝ}(t:0<T):
    IntegrableOn (fun y:ℝ=>1/y^n) (Ioi T) ∧
    (∫y in Ioi T, (1/y^n))=1/(T^(n-1)*(n-1:ℕ)):=by
  have un:(1:ℝ)<n:=by exact_mod_cast hn
  have p: (-(n:ℝ)) < -1:=by linarith
  have ep (y:ℝ)(h:0<y):y^(-(n:ℝ))=1/y^n:=by rw[rpow_neg h.le,rpow_natCast,one_div]
  constructor
  · exact (integrableOn_Ioi_rpow_of_lt p t).congr_fun (fun x hx=>ep x (t.trans hx)) measurableSet_Ioi
  · calc _ = (∫y in Ioi T, y^(-(n:ℝ))):=by apply setIntegral_congr_fun measurableSet_Ioi;intro y hy;exact (ep y (t.trans hy)).symm
         _ = _:=by
            rw[integral_Ioi_rpow_of_lt p t]
            have eq: -(n:ℝ)+1 = -((n-1:ℕ):ℝ):=by rw[Nat.cast_sub (by omega:1≤n)];push_cast;ring
            rw[eq,rpow_neg t.le,rpow_natCast];ring

def M (T:ℝ):ℝ:=T^10/(106*(den π (speed*T))^2)
lemma pointwise_moments {T y:ℝ}(hv:2*π<speed*T)(hy:T≤y):
    K y^2≤ M T*(1/y^10) ∧ y*(K y)^2≤M T*(1/y^9):=by
  have t:0<T:=by unfold speed at hv;linarith[pi_pos]
  have yy:=t.trans_le hy
  have d:=den_positive pi_pos hv
  have zz:0<Z:=by linarith[Z_gt]
  have z:=sqrt_pos.mpr zz
  have b:=physical_tail hv hy
  have e:=sq_le_sq₀ (abs_nonneg (K y)) (by positivity) |>.mpr b
  rw[sq_abs] at e
  have e2: (1/(sqrt Z*den π (speed*T))*(T/y)^5)^2 = (T^10/(Z*(den π (speed*T))^2))*(1/y^10):=by
    rw[mul_pow,div_pow,mul_pow,Real.sq_sqrt zz.le];field_simp <;> ring
  rw[e2] at e
  have q: T^10/(Z*den π (speed*T)^2)≤M T:=div_le_div_of_nonneg_left (by positivity) (by positivity)
      (mul_le_mul_of_nonneg_right Z_gt.le (sq_nonneg _))
  have h:=e.trans (mul_le_mul_of_nonneg_right q (by positivity))
  refine ⟨h,?_⟩
  calc _≤y*(M T*(1/y^10)):=mul_le_mul_of_nonneg_left h yy.le
       _=_:=by field_simp <;> ring
end
end SphericalDesigns.Construction.Window

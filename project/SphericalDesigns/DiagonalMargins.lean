import SphericalDesigns.DiagonalBand
namespace SphericalDesigns.Polar.DiagonalBand
open Real Finset
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 1000000
theorem second_upper(m:ℕ):growth m^2≤(m:ℝ)+1:=by
 induction m with
 |zero=>simp[growth]
 |succ m ih=>
  have d:(ds m)^2=(2*(m:ℝ)+3)/(2*m+2):=Real.sq_sqrt (by positivity)
  have p:growth (m+1)=growth m*ds m:=prod_range_succ ..
  rw[p,mul_pow,Nat.cast_succ]
  apply (mul_le_mul_of_nonneg_right ih (sq_nonneg _)).trans
  rw[d,←mul_div_assoc,div_le_iff₀ (by positivity)];nlinarith
theorem factor953_upper:(factor 953)^2≤954:=by
 unfold factor;rw[div_pow,mul_pow,Real.sq_sqrt (by positivity),div_le_iff₀ (by positivity)]
 have p:=(second_upper 953);norm_num1 at p ⊢;linarith only[p]
private theorem outside_number : (451/500:ℝ)^952≤1/10^40:=by
 rw[div_pow,div_le_div_iff₀ (by positivity) (by positivity),one_mul]
 exact_mod_cast (by decide +kernel:(451:ℕ)^952*(10^40)≤500^952)
theorem outside_pair{a b:ℝ}(ao:0≤a)(bo:0≤b)(ap:a≤π)(bp:b≤π)(dal:|a-b|≤(18/10)/954)
  (notIn:sin a < 9/10 ∨ sin b < 9/10):
  |sin a^952|≤1/10^40 ∧ |sin b^952|≤1/10^40:=by
 have s:|sin a-sin b|≤|a-b|:=by
   rw[sin_sub_sin,abs_mul,abs_mul,abs_of_pos (by norm_num:0<(2:ℝ))]
   have g:=mul_le_mul (abs_sin_le_abs (x:=(a-b)/2)) (abs_cos_le_one ((a+b)/2)) (abs_nonneg _) (abs_nonneg _)
   rw[abs_div,abs_of_pos (by norm_num:0<(2:ℝ)),mul_one] at g
   linarith only[g]
 have h:=abs_le.mp (s.trans dal)
 have sa:sin a≤451/500:=by rcases notIn with c|c <;>linarith
 have sb:sin b≤451/500:=by rcases notIn with c|c <;>linarith
 have one(x:ℝ)(p:0≤sin x)(hi:sin x≤451/500):|sin x^952|≤1/10^40:=by
  rw[abs_of_nonneg (pow_nonneg p _)];exact (pow_le_pow_left₀ p hi 952).trans outside_number
 exact ⟨one _ (sin_nonneg_of_nonneg_of_le_pi ao ap) sa,one _ (sin_nonneg_of_nonneg_of_le_pi bo bp) sb⟩
/-- Elementary signed final budget for the actual highest-order band:
4 groups contribute, while all 504 may be charged the exponential smallness
of the patch outside the bulk. Factors 1/2 and 1/954² have not been dropped. -/
theorem four_suffice :
 (17/10000:ℝ) < 4*(1339/(2*954^2))*(21/1000)*30*(2*94/100)^2 -
      504 * (1500/(954^2)) * 10^9 *954 * 16 /(10^40)^2:=by norm_num
#print axioms second_upper
#print axioms outside_pair
#print axioms four_suffice
end
end SphericalDesigns.Polar.DiagonalBand

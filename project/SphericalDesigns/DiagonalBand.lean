import SphericalDesigns.Interval.TangentBoxes
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
namespace SphericalDesigns.Polar.DiagonalBand
open Real Finset
noncomputable section
set_option maxHeartbeats 850000
set_option maxRecDepth 32768
def growth(m:ℕ):ℝ:=∏j∈range m,ds j
lemma growth_pos(m:ℕ):0<growth m:=by
 apply prod_pos;intro j _;unfold ds;apply Real.sqrt_pos_of_pos;positivity
/-- Elementary Wallis product bound, with no asymptotic or numerical factorial estimates. -/
theorem fourth_lower(m:ℕ):(m:ℝ)+1≤(growth m)^4:=by
 induction m with
 |zero=>simp[growth]
 |succ m ih=>
  have pos:0<(2*(m:ℝ)+2):=by positivity
  have d:(ds m)^2=(2*(m:ℝ)+3)/(2*m+2):=Real.sq_sqrt (by positivity)
  have step:(m:ℝ)+2≤((m:ℝ)+1)*(ds m)^4:=by
    rw[show (ds m)^4=((ds m)^2)^2 by ring,d,div_pow]
    rw[mul_div_assoc',le_div_iff₀ (sq_pos_of_pos pos)];nlinarith
  have p:growth (m+1)=growth m*ds m:=prod_range_succ ..
  rw [p,mul_pow,Nat.cast_succ]
  exact (by linarith: (m:ℝ)+1+1≤m+2).trans (step.trans (mul_le_mul_of_nonneg_right ih (by positivity)))
def factor(m:ℕ):ℝ:=(m:ℝ)*growth m/Real.sqrt ((m:ℝ)*(m+1))
theorem physical_diag {m:ℕ}{u:ℝ}(hu:sin u≠0):
 eastCol m 0 u=factor m*(sin u)^(m-1) ∧ northCol m 0 u=cos u*(factor m*(sin u)^(m-1)):=by
 constructor
 · rw[east_diag m u hu];unfold factor growth;ring
 · rw[←show eastCol m 0 u=factor m*(sin u)^(m-1) by rw[east_diag m u hu];unfold factor growth;ring,north_diag m u hu];unfold eastCol;ring
private lemma growth_number(g:ℝ)(h:954≤g^4):30 ≤ 953^2*g^2/(953*954):=by
 by_contra! e
 have z:g^2<154/5:=by linarith
 nlinarith only[h,mul_pos (sub_pos.mpr z) (show 0<(154/5:ℝ)+g^2 by positivity)]
theorem factor953_sq:30≤(factor 953)^2:=by
 have h:954≤(growth 953)^4:=by simpa only [Nat.cast_ofNat,show (953:ℝ)+1=954 by norm_num] using fourth_lower 953
 unfold factor;rw[div_pow,mul_pow,Real.sq_sqrt (by positivity)]
 exact_mod_cast growth_number (growth 953) h
private lemma cos_small {u:ℝ}(s:9/10≤sin u):|cos u|≤44/100:=by
 have h:=Real.sin_sq_add_cos_sq u
 apply (sq_le_sq₀ (abs_nonneg _) (by norm_num)).mp
 rw[sq_abs];nlinarith only [h,mul_nonneg (sub_nonneg.mpr s) (show 0≤sin u+9/10 by linarith)]
lemma near_angle {a b:ℝ}(a0:0≤a)(bp:b≤π)(ab:a≤b)(sa:9/10≤sin a)(sb:9/10≤sin b):
 |sin a-sin b|≤44/100*(b-a):=by
 have ca:=abs_le.mp (cos_small sa);have cb:=abs_le.mp (cos_small sb)
 have cm:|cos ((a+b)/2)|≤44/100:=abs_le.mpr ⟨cb.1.trans (cos_le_cos_of_nonneg_of_le_pi (by linarith) bp (by linarith)),(cos_le_cos_of_nonneg_of_le_pi a0 (by linarith) (by linarith)).trans ca.2⟩
 rw[sin_sub_sin,abs_mul,abs_mul,abs_of_nonneg (by norm_num:0≤(2:ℝ))]
 have h:=mul_le_mul (abs_sin_le_abs (x:=(a-b)/2)) cm (abs_nonneg _) (abs_nonneg _)
 rw[abs_of_nonpos (by linarith:(a-b)/2≤0)] at h
 nlinarith only[h]
private lemma power_ratio {a b:ℝ}(a0:0≤a)(b0:0≤b)(h:a≤(1001/1000)*b):a^952≤3*b^952:=by
 have ht:(1001/1000:ℝ)^952≤3:=by
   rw[div_pow,div_le_iff₀ (by positivity)]
   exact_mod_cast (by decide +kernel : (1001:ℕ)^952≤3*1000^952)
 calc a^952≤((1001/1000)*b)^952:=pow_le_pow_left₀ a0 h _
      _≤3*b^952:=by rw[mul_pow];exact mul_le_mul_of_nonneg_right ht (by positivity)
theorem comparable {a b:ℝ}(ao:0≤a)(bo:0≤b)(ap:a≤π)(bp:b≤π)(sa:9/10≤sin a)(sb:9/10≤sin b)(da:|a-b|≤(18/10)/954):
 |sin a^952-sin b^952|≤(1/2)*(sin a^952+sin b^952):=by
 have d:|sin a-sin b|≤(44/100)*((18/10)/954):=by
   rcases le_total a b with u|u
   · rw[abs_of_nonpos (by linarith)] at da
     exact (near_angle ao bp u sa sb).trans (mul_le_mul_of_nonneg_left (by linarith) (by norm_num))
   · rw[abs_sub_comm];rw[abs_of_nonneg (by linarith)] at da
     exact (near_angle bo ap u sb sa).trans (mul_le_mul_of_nonneg_left da (by norm_num))
 have e:=abs_le.mp d
 have ab:=power_ratio (a:=sin a) (b:=sin b) (by linarith) (by linarith) (by linarith)
 have ba:=power_ratio (a:=sin b) (b:=sin a) (by linarith) (by linarith) (by linarith)
 exact abs_le.mpr ⟨by linarith,by linarith⟩
/-- The signed H and V rule on central paired polygons yields a genuinely
positive lower bound on the diagonal-mode source for arbitrary chart shifts. -/
theorem central_signed {a b:ℝ}(ao:0≤a)(bo:0≤b)(ap:a≤π)(bp:b≤π)(sa:9/10≤sin a)(sb:9/10≤sin b)(da:|a-b|≤(18/10)/954):
 let U:=sin a^952;let V:=sin b^952
 (21/1000:ℝ)*(U+V)^2≤(82/1000)*(U+V)^2-(91/1000)*(U-V)^2+
 (16/100)*(cos a*U+cos b*V)^2-(194/1000)*(cos a*U-cos b*V)^2:=by
 dsimp only
 have d:=comparable ao bo ap bp sa sb da
 have ca:=cos_small sa;have cb:=cos_small sb
 have A:0≤sin a^952:=by positivity
 have B:0≤sin b^952:=by positivity
 have diff:=sq_le_sq₀ (abs_nonneg (sin a^952-sin b^952)) (show 0≤(1/2:ℝ)*(sin a^952+sin b^952) by positivity)
 have d2:=diff.mpr d;rw[sq_abs,mul_pow] at d2
 have c:|cos a*sin a^952-cos b*sin b^952|≤(44/100)*(sin a^952+sin b^952):=by
  have h:=abs_sub (cos a*sin a^952) (cos b*sin b^952)
  rw[abs_mul,abs_mul,abs_of_nonneg A,abs_of_nonneg B] at h
  rw[mul_add];exact h.trans (add_le_add (mul_le_mul_of_nonneg_right ca A) (mul_le_mul_of_nonneg_right cb B))
 have c2:=(sq_le_sq₀ (abs_nonneg _) (show 0≤(44/100:ℝ)*(sin a^952+sin b^952) by positivity)).mpr c
 rw[sq_abs,mul_pow] at c2
 linarith only[d2,c2,sq_nonneg (sin a^952+sin b^952),sq_nonneg (cos a*sin a^952+cos b*sin b^952)]
#print axioms fourth_lower
#print axioms factor953_sq
#print axioms central_signed
end
end SphericalDesigns.Polar.DiagonalBand

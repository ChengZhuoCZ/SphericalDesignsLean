import SphericalDesigns.MoreLegendre
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 2000000
private theorem small6 (a b c:ℝ) (b0:0<a) (b1:a<b) (b2:b<c) (b3:c<1)
    (h2 : a^2+b^2+c^2 = 7/6)
    (h4 : a^4+b^4+c^4 = 7/10)
    (h6 : a^6+b^6+c^6 = 7/14) : HasSquareDesign 6 :=by
  let z : Fin 7 → ℝ := ![-c,-b,-a,0,a,b,c]
  apply square_of_real_zonal z
  · intro i;fin_cases i <;> rw[abs_lt] <;> norm_num [z] <;> constructor <;>linarith
  · apply StrictMono.injective
    apply Fin.strictMono_iff_lt_succ.mpr
    intro i;fin_cases i
    · change -c < -b; linarith
    · change -b < -a; linarith
    · change -a < 0; linarith
    · change 0 < a; linarith
    · change a < b; linarith
    · change b < c; linarith
  · intro k hk ht;interval_cases k <;> try omega
    · norm_num [Fin.sum_univ_succ,z,raw1] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw2] <;> linear_combination (3:ℝ)*h2
    · norm_num [Fin.sum_univ_succ,z,raw3] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw4] <;> linear_combination (-15/2:ℝ)*h2+(35/4:ℝ)*h4
    · norm_num [Fin.sum_univ_succ,z,raw5] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw6] <;> linear_combination (105/8:ℝ)*h2+(-315/8:ℝ)*h4+(231/8:ℝ)*h6
theorem degree6: HasSquareDesign 6 :=by
  let f:ℝ→ℝ:=cubic (7/6:ℝ) (119/360:ℝ) (149/6480:ℝ)
  have fcont:Continuous f:=by unfold f cubic;fun_prop
  obtain ⟨w,hw,hw0⟩:=root_between fcont (a:=(1/10:ℝ)) (b:=(2/19:ℝ)) (by norm_num) (by left;norm_num [f,cubic])
  obtain ⟨x,hx,hx0⟩:=root_between fcont (a:=(7/25:ℝ)) (b:=(2/7:ℝ)) (by norm_num) (by right;norm_num [f,cubic])
  obtain ⟨y,hy,hy0⟩:=root_between fcont (a:=(7/9:ℝ)) (b:=(11/14:ℝ)) (by norm_num) (by left;norm_num [f,cubic])
  have hh:=cubic_moments (show w<x by linarith [hw.2,hx.1]) (show x<y by linarith [hx.2,hy.1]) hw0 hx0 hy0
  obtain ⟨p1,p2,p3⟩:=hh
  have hh3: True:=trivial
  have wp:0<w:=by linarith [hw.1]
  have xp:0<x:=by linarith [hx.1]
  have yp:0<y:=by linarith [hy.1]
  apply small6 (Real.sqrt w) (Real.sqrt x) (Real.sqrt y)
  · apply Real.sqrt_pos_of_pos;positivity
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hw.2,hx.1]
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hx.2,hy.1]
  · apply (Real.sqrt_lt' zero_lt_one).mpr;linarith [hy.2]
  · simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y)]
    linear_combination p1
  · simp_rw [show 4=2*2 by decide,pow_mul];simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y)]
    linear_combination p2
  · simp_rw [show 6=2*3 by decide,pow_mul];simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y)]
    linear_combination p3
end
end SphericalDesigns.Polar

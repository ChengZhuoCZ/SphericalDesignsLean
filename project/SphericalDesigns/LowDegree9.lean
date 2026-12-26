import SphericalDesigns.MoreLegendre
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 2000000
private theorem small9 (a b c d e:ℝ) (b0:0<a) (b1:a<b) (b2:b<c) (b3:c<d) (b4:d<e) (b5:e<1)
    (h2 : a^2+b^2+c^2+d^2+e^2 = 10/6)
    (h4 : a^4+b^4+c^4+d^4+e^4 = 10/10)
    (h6 : a^6+b^6+c^6+d^6+e^6 = 10/14)
    (h8 : a^8+b^8+c^8+d^8+e^8 = 10/18) : HasSquareDesign 9 :=by
  let z : Fin 10 → ℝ := ![-e,-d,-c,-b,-a,a,b,c,d,e]
  apply square_of_real_zonal z
  · intro i;fin_cases i <;> rw[abs_lt] <;> norm_num [z] <;> constructor <;>linarith
  · apply StrictMono.injective
    apply Fin.strictMono_iff_lt_succ.mpr
    intro i;fin_cases i
    · change -e < -d; linarith
    · change -d < -c; linarith
    · change -c < -b; linarith
    · change -b < -a; linarith
    · change -a < a; linarith
    · change a < b; linarith
    · change b < c; linarith
    · change c < d; linarith
    · change d < e; linarith
  · intro k hk ht;interval_cases k <;> try omega
    · norm_num [Fin.sum_univ_succ,z,raw1] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw2] <;> linear_combination (3:ℝ)*h2
    · norm_num [Fin.sum_univ_succ,z,raw3] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw4] <;> linear_combination (-15/2:ℝ)*h2+(35/4:ℝ)*h4
    · norm_num [Fin.sum_univ_succ,z,raw5] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw6] <;> linear_combination (105/8:ℝ)*h2+(-315/8:ℝ)*h4+(231/8:ℝ)*h6
    · norm_num [Fin.sum_univ_succ,z,raw7] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw8] <;> linear_combination (-315/16:ℝ)*h2+(3465/32:ℝ)*h4+(-3003/16:ℝ)*h6+(6435/64:ℝ)*h8
    · norm_num [Fin.sum_univ_succ,z,raw9] <;> ring
theorem degree9: HasSquareDesign 9 :=by
  let f:ℝ→ℝ:=quartic (122/75:ℝ) (4634/5625:ℝ) (1270558/8859375:ℝ) (2828951/664453125:ℝ)
  have fcont:Continuous f:=by unfold f quartic;fun_prop
  obtain ⟨w,hw,hw0⟩:=root_between fcont (a:=(1/28:ℝ)) (b:=(1/27:ℝ)) (by norm_num) (by right;norm_num [f,quartic])
  obtain ⟨x,hx,hx0⟩:=root_between fcont (a:=(11/34:ℝ)) (b:=(1/3:ℝ)) (by norm_num) (by left;norm_num [f,quartic])
  obtain ⟨y,hy,hy0⟩:=root_between fcont (a:=(7/17:ℝ)) (b:=(5/12:ℝ)) (by norm_num) (by right;norm_num [f,quartic])
  obtain ⟨z,hz,hz0⟩:=root_between fcont (a:=(11/13:ℝ)) (b:=(17/20:ℝ)) (by norm_num) (by left;norm_num [f,quartic])
  have hh:=quartic_moments (show w<x by linarith [hw.2,hx.1]) (show x<y by linarith [hx.2,hy.1]) (show y<z by linarith [hy.2,hz.1]) hw0 hx0 hy0 hz0
  obtain ⟨p1,p2,p3,p4⟩:=hh
  have hh4: True:=trivial
  have wp:0<w:=by linarith [hw.1]
  have xp:0<x:=by linarith [hx.1]
  have yp:0<y:=by linarith [hy.1]
  have zp:0<z:=by linarith [hz.1]
  apply small9 (Real.sqrt w) (Real.sqrt ((1:ℝ)/25)) (Real.sqrt x) (Real.sqrt y) (Real.sqrt z)
  · apply Real.sqrt_pos_of_pos;positivity
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hw.2]
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hx.1]
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hx.2,hy.1]
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hy.2,hz.1]
  · apply (Real.sqrt_lt' zero_lt_one).mpr;linarith [hz.2]
  · simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤((1:ℝ)/25)),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y),Real.sq_sqrt (by positivity : 0≤z)]
    linear_combination p1
  · simp_rw [show 4=2*2 by decide,pow_mul];simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤((1:ℝ)/25)),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y),Real.sq_sqrt (by positivity : 0≤z)]
    linear_combination p2
  · simp_rw [show 6=2*3 by decide,pow_mul];simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤((1:ℝ)/25)),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y),Real.sq_sqrt (by positivity : 0≤z)]
    linear_combination p3
  · simp_rw [show 8=2*4 by decide,pow_mul];simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤((1:ℝ)/25)),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y),Real.sq_sqrt (by positivity : 0≤z)]
    linear_combination p4
end
end SphericalDesigns.Polar

import SphericalDesigns.MoreLegendre
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 2000000
private theorem small8 (a b c d:ℝ) (b0:0<a) (b1:a<b) (b2:b<c) (b3:c<d) (b4:d<1)
    (h2 : a^2+b^2+c^2+d^2 = 9/6)
    (h4 : a^4+b^4+c^4+d^4 = 9/10)
    (h6 : a^6+b^6+c^6+d^6 = 9/14)
    (h8 : a^8+b^8+c^8+d^8 = 9/18) : HasSquareDesign 8 :=by
  let z : Fin 9 → ℝ := ![-d,-c,-b,-a,0,a,b,c,d]
  apply square_of_real_zonal z
  · intro i;fin_cases i <;> rw[abs_lt] <;> norm_num [z] <;> constructor <;>linarith
  · apply StrictMono.injective
    apply Fin.strictMono_iff_lt_succ.mpr
    intro i;fin_cases i
    · change -d < -c; linarith
    · change -c < -b; linarith
    · change -b < -a; linarith
    · change -a < 0; linarith
    · change 0 < a; linarith
    · change a < b; linarith
    · change b < c; linarith
    · change c < d; linarith
  · intro k hk ht;interval_cases k <;> try omega
    · norm_num [Fin.sum_univ_succ,z,raw1] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw2] <;> linear_combination (3:ℝ)*h2
    · norm_num [Fin.sum_univ_succ,z,raw3] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw4] <;> linear_combination (-15/2:ℝ)*h2+(35/4:ℝ)*h4
    · norm_num [Fin.sum_univ_succ,z,raw5] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw6] <;> linear_combination (105/8:ℝ)*h2+(-315/8:ℝ)*h4+(231/8:ℝ)*h6
    · norm_num [Fin.sum_univ_succ,z,raw7] <;> ring
    · norm_num [Fin.sum_univ_succ,z,raw8] <;> linear_combination (-315/16:ℝ)*h2+(3465/32:ℝ)*h4+(-3003/16:ℝ)*h6+(6435/64:ℝ)*h8
theorem degree8: HasSquareDesign 8 :=by
  let f:ℝ→ℝ:=quartic (3/2:ℝ) (27/40:ℝ) (57/560:ℝ) (53/22400:ℝ)
  have fcont:Continuous f:=by unfold f quartic;fun_prop
  obtain ⟨w,hw,hw0⟩:=root_between fcont (a:=(1/36:ℝ)) (b:=(1/35:ℝ)) (by norm_num) (by right;norm_num [f,quartic])
  obtain ⟨x,hx,hx0⟩:=root_between fcont (a:=(5/18:ℝ)) (b:=(2/7:ℝ)) (by norm_num) (by left;norm_num [f,quartic])
  obtain ⟨y,hy,hy0⟩:=root_between fcont (a:=(5/14:ℝ)) (b:=(4/11:ℝ)) (by norm_num) (by right;norm_num [f,quartic])
  obtain ⟨z,hz,hz0⟩:=root_between fcont (a:=(34/41:ℝ)) (b:=(5/6:ℝ)) (by norm_num) (by left;norm_num [f,quartic])
  have hh:=quartic_moments (show w<x by linarith [hw.2,hx.1]) (show x<y by linarith [hx.2,hy.1]) (show y<z by linarith [hy.2,hz.1]) hw0 hx0 hy0 hz0
  obtain ⟨p1,p2,p3,p4⟩:=hh
  have hh4: True:=trivial
  have wp:0<w:=by linarith [hw.1]
  have xp:0<x:=by linarith [hx.1]
  have yp:0<y:=by linarith [hy.1]
  have zp:0<z:=by linarith [hz.1]
  apply small8 (Real.sqrt w) (Real.sqrt x) (Real.sqrt y) (Real.sqrt z)
  · apply Real.sqrt_pos_of_pos;positivity
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hw.2,hx.1]
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hx.2,hy.1]
  · apply Real.sqrt_lt_sqrt (by positivity);linarith [hy.2,hz.1]
  · apply (Real.sqrt_lt' zero_lt_one).mpr;linarith [hz.2]
  · simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y),Real.sq_sqrt (by positivity : 0≤z)]
    linear_combination p1
  · simp_rw [show 4=2*2 by decide,pow_mul];simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y),Real.sq_sqrt (by positivity : 0≤z)]
    linear_combination p2
  · simp_rw [show 6=2*3 by decide,pow_mul];simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y),Real.sq_sqrt (by positivity : 0≤z)]
    linear_combination p3
  · simp_rw [show 8=2*4 by decide,pow_mul];simp only [Real.sq_sqrt (by positivity : 0≤w),Real.sq_sqrt (by positivity : 0≤x),Real.sq_sqrt (by positivity : 0≤y),Real.sq_sqrt (by positivity : 0≤z)]
    linear_combination p4
end
end SphericalDesigns.Polar

import SphericalDesigns.WindMasks.Words
namespace SphericalDesigns.Mask
def point(a k:ℤ):ZWord→ℤ×ℤ
 | []=>(1,0)
 | c::p=>let z:=point a k p;(k*z.1,c*z.1+a*z.2)
theorem point_den(a k:ℤ)(p:ZWord):(point a k p).1=k^p.length:=by
 induction p with
 |nil=>simp[point]
 |cons h t ih=>simp only[point,List.length_cons,ih,pow_succ];ring
theorem point_value(a k:ℤ)(p:ZWord)(kp:0<k):
 (k:ℝ)*(point a k p).2=(point a k p).1*eval ((a:ℝ)/k) p:=by
 have kn:(k:ℝ)≠0:=by exact_mod_cast (ne_of_gt kp)
 induction p with
 |nil=>simp[point,eval]
 |cons h t ih=>
  simp only[point,eval,Int.cast_add,Int.cast_mul]
  field_simp [kn] at *
  linear_combination (a:ℝ)*ih
theorem inside_closed {p:ZWord}{a b k:ℤ}(kp:0<k)(hp:allpos (lift a b k p).2=true)
 (ep:0<(point b k p).2){x:ℝ}(lo:(a:ℝ)≤k*x)(hi:k*x≤(b:ℝ)):0<eval x p:=by
 rcases hi.lt_or_eq with hh|hh
 · exact inside kp hp lo hh
 have ke:0<(k:ℝ):=by exact_mod_cast kp
 have xx:(b:ℝ)/k=x:=(div_eq_iff ke.ne').mpr (by linarith)
 have h:=point_value b k p kp
 rw[xx,point_den,Int.cast_pow] at h
 exact pos_of_mul_pos_right (h ▸ mul_pos ke (by exact_mod_cast ep)) (pow_nonneg ke.le _)
#print axioms inside_closed
end SphericalDesigns.Mask

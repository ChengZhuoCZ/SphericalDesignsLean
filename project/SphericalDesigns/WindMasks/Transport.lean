import SphericalDesigns.WindMasks.Radix
import SphericalDesigns.WindMasks.Point
namespace SphericalDesigns.Mask
theorem hom_value(a b k B:ℤ)(p:ZWord):
 zeval B (lift a b k p).1=(point (a+b*B) (k+k*B) p).1 ∧
 zeval B (lift a b k p).2=(point (a+b*B) (k+k*B) p).2:=by
 induction p with
 |nil=>simp[lift,point,zeval]
 |cons h t ih=>simp only[lift,point,zlin,zadd,zscale,ih.1,ih.2];simp
theorem lift_size {a b k C:ℤ}(hp:1≤C)(dk:|k|+|k|≤C)(da:|a|+|b|≤C)(p:ZWord):
 size (lift a b k p).1≤C^p.length ∧ size (lift a b k p).2≤C^p.length*size p:=by
 induction p with
 |nil=>simp[lift,size]
 |cons h t ih=>
  obtain ⟨ih1,ih2⟩:=ih
  simp only[lift,List.length_cons,pow_succ,size]
  constructor
  · calc
     _≤ (|k|+|k|)*size (lift a b k t).1 :=size_lin _ _ _
     _≤ C*C^t.length :=mul_le_mul dk ih1 (size_nonneg _) (by omega)
     _=_:=mul_comm _ _
  · calc
     _ ≤ size (scale h (lift a b k t).1)+size (lin a b (lift a b k t).2):=size_add _ _
     _ ≤ |h| *C^t.length+C*(C^t.length*size t):=by
      rw[size_scale];exact add_le_add (mul_le_mul_of_nonneg_left ih1 (abs_nonneg _))
        ((size_lin _ _ _).trans (mul_le_mul da ih2 (size_nonneg _) (by omega)))
     _ ≤ C^t.length*C*(|h|+size t):=by
       have z:=mul_le_mul_of_nonneg_right (show 1≤C from hp) (mul_nonneg (show 0≤C^t.length by positivity) (abs_nonneg h));nlinarith
/-- An integer homography is evaluated *once*, not once per coefficient.
The candidate polynomial is tested independently against the signed-digit
radius and all its coefficients are positive. No unverified root oracle. -/
theorem strict_radix {a b k C B:ℤ}{p q:ZWord}(kp:0<k)(cp:1≤C)
 (kd:|k|+|k|≤C)(ad:|a|+|b|≤C)(bp:0<B)
 (bd:C^p.length*size p+size q<B)(val:(point (a+b*B) (k+k*B) p).2=zeval B q)
 (positive:allpos q=true){x:ℝ}(lo:(a:ℝ)≤k*x)(hi:k*x<b):0<eval x p:=by
 let y:ℝ:=(k*x-a)/(b-k*x)
 have yp:0≤y:=div_nonneg (by linarith) (by linarith)
 have den:0<(k:ℝ)+k*y:=add_pos_of_pos_of_nonneg (by exact_mod_cast kp) (mul_nonneg (by exact_mod_cast kp.le) yp)
 have yy:((a:ℝ)+b*y)/(k+k*y)=x:=by
  apply (div_eq_iff den.ne').mpr
  have t:y*(b-k*x)=k*x-a:=div_mul_cancel₀ _ (by linarith)
  linarith only[t]
 have v:=lift_value (a:=a) (b:=b) (k:=k) p y den.ne'
 rw[yy,lift_den] at v
 have w:=real_of_radix bp (lift a b k p).2 q
   (by linarith[(lift_size cp kd ad p).2]) (((hom_value a b k B p).2).trans val) y
 exact pos_of_mul_pos_right (v ▸ mul_pos den (w ▸ eval_pos positive yp)) (pow_nonneg den.le _)
#print axioms strict_radix
end SphericalDesigns.Mask

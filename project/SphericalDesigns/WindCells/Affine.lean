import SphericalDesigns.WindMasks.Transport
namespace SphericalDesigns.Mask
/-- q((a+u)/k), with a constant positive denominator; right-hand integer
values permit a single-at-radix certification of *all* translated jets. -/
def aff(a k:ℤ):ZWord→ℤ×ZWord
 | []=>(1,[])
 | c::p=>let s:=aff a k p;(k*s.1,add [c*s.1] (lin a 1 s.2))
theorem aff_den(a k:ℤ)(p:ZWord):(aff a k p).1=k^p.length:=by
 induction p with
 |nil=>simp[aff]
 |cons c p ih=>simp only[aff,List.length_cons,ih,pow_succ];ring
theorem aff_value(a k:ℤ)(p:ZWord)(y:ℝ)(hk:0<k):
 (k:ℝ)*eval y (aff a k p).2=(aff a k p).1*eval (((a:ℝ)+y)/k) p:=by
 have hn:(k:ℝ)≠0:=by exact_mod_cast (ne_of_gt hk)
 induction p with
 |nil=>simp[aff,eval]
 |cons c p ih=>
  simp only[aff,eval_add,eval,eval_lin,Int.cast_mul,Int.cast_one,one_mul,mul_zero,add_zero]
  field_simp[hn] at *;linear_combination ((a:ℝ)+y)*ih
theorem afZ(a k B:ℤ)(p:ZWord):zeval B (aff a k p).2=(point (a+B) k p).2:=by
 induction p with
 |nil=>rfl
 |cons c p ih=>simp only[aff,point,zadd,zeval,zlin,ih,aff_den,point_den,one_mul,mul_zero,add_zero]
theorem aff_bound {a k C:ℤ}(kc:0≤k)(kl:k≤C)(ac:|a|+1≤C)(p:ZWord):
 size (aff a k p).2≤C^p.length*size p:=by
 have cp:1≤C:=by linarith[abs_nonneg a]
 induction p with
 |nil=>simp[aff,size]
 |cons c p ih=>
  simp only[aff,List.length_cons,pow_succ,size]
  have a0:=size_add [c*(aff a k p).1] (lin a 1 (aff a k p).2)
  simp only[size,add_zero,aff_den,abs_mul,abs_of_nonneg (pow_nonneg kc _)] at a0
  have a1:=size_lin a 1 (aff a k p).2;rw[abs_one] at a1
  have t:=mul_le_mul ac ih (size_nonneg _) (by omega)
  have v:=mul_le_mul_of_nonneg_left (pow_le_pow_left₀ kc kl p.length) (abs_nonneg c)
  have vv:=mul_le_mul_of_nonneg_right cp (mul_nonneg (show 0≤C^p.length by positivity) (abs_nonneg c))
  rw[aff_den a k p];nlinarith only[a0,a1,t,v,vv]
theorem original_aff {a k C B:ℤ}(p q:ZWord)(kp:0<k)(kl:k≤C)(ac:|a|+1≤C)(bp:0<B)
 (bd:C^p.length*size p+size q<B)(v:(point (a+B) k p).2=zeval B q)(u:ℝ):
 (k:ℝ)*eval u q=(k:ℝ)^p.length*eval (((a:ℝ)+u)/k) p:=by
 have w:=real_of_radix bp _ q (by linarith[aff_bound kp.le kl ac p]) ((afZ a k B p).trans v) u
 rw[←w,←Int.cast_pow,←aff_den a k p];exact aff_value _ _ _ _ kp
#print axioms original_aff
end SphericalDesigns.Mask

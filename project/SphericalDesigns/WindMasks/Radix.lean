import SphericalDesigns.WindMasks.Words
namespace SphericalDesigns.Mask
/-- Exact evaluation into integers for Kronecker substitution. -/
def zeval (x:ℤ):ZWord→ℤ
 | []=>0
 | a::t=>a+x*zeval x t
def size:ZWord→ℤ
 | []=>0
 | a::t=> |a|+size t
theorem size_nonneg(p:ZWord):0≤size p:=by induction p with |nil=>rfl |cons a t ih=>exact add_nonneg (abs_nonneg _) ih
theorem size_add(p q:ZWord):size (add p q)≤size p+size q:=by
 induction p generalizing q with
 |nil=>simp[add,size]
 |cons h t ih=>
  cases q with
  |nil=>simp[add,size]
  |cons a s=>simp only[add,size];linarith[abs_add_le h a,ih s]
theorem size_scale(a:ℤ)(p:ZWord):size (scale a p)=|a| *size p:=by
 induction p with
 |nil=>simp[scale,size]
 |cons h t ih=>change |a*h|+size (scale a t)=|a| *(|h|+size t);rw[ih,abs_mul];ring
theorem size_lin(a b:ℤ)(p:ZWord):size (lin a b p)≤(|a|+|b|)*size p:=by
 have h:=size_add (scale a p) (0::scale b p)
 simpa only[lin,size,size_scale,abs_zero,zero_add,add_mul] using h
theorem zadd(x:ℤ)(p q:ZWord):zeval x (add p q)=zeval x p+zeval x q:=by
 induction p generalizing q with
 |nil=>simp[add,zeval]
 |cons a t ih=>cases q <;>simp only[add,zeval,ih] <;>ring
theorem zscale(x a:ℤ)(p:ZWord):zeval x (scale a p)=a*zeval x p:=by
 induction p with
 |nil=>simp[scale,zeval]
 |cons h t ih=>change a*h+x*zeval x (scale a t)=a*(h+x*zeval x t);rw[ih];ring
theorem zlin(x a b:ℤ)(p:ZWord):zeval x (lin a b p)=(a+b*x)*zeval x p:=by
 simp only[lin,zadd,zscale,zeval];ring
/-- Integer base determines a real polynomial if every true/candidate digit pair
belongs to a range narrower than that base. Leading zero slots are harmless. -/
theorem real_of_radix {B:ℤ}(bp:0<B)(p q:ZWord)(bd:size p+size q<B)
 (z:zeval B p=zeval B q)(x:ℝ):eval x p=eval x q:=by
 have lead (a b u v:ℤ)(h:a+B*u=b+B*v)(ab:|a|+|b|<B):a=b ∧ u=v:=by
  have d:B∣a-b:=⟨v-u,by linear_combination h⟩
  have ee:a-b=0:=by
   by_contra n
   have h0:=Int.le_of_dvd (abs_pos.mpr n) ((dvd_abs B _).mpr d)
   linarith [abs_sub a b]
  constructor
  · omega
  · have e:B*(u-v)=0:=by linear_combination h-ee
    exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left bp.ne')
 have zero(t:ZWord)(d:size t<B)(e:zeval B t=0):eval x t=0:=by
  induction t with
  |nil=>rfl
  |cons a t ih=>
   simp only[zeval] at e
   have k:=lead a 0 (zeval B t) 0 (by linarith) (by simp only[abs_zero,add_zero];change |a|+size t<B at d;linarith[size_nonneg t])
   simp only[eval,k.1,Int.cast_zero,zero_add,ih (by change |a|+size t<B at d;linarith[abs_nonneg a]) k.2,mul_zero]
 induction p generalizing q with
 |nil=>simp only[size,zero_add,zeval,eval] at *;exact (zero q bd z.symm).symm
 |cons a p ih=>
  cases q with
  |nil=>simp only[size,add_zero,zeval,eval] at bd z ⊢;exact zero (a::p) bd z
  |cons b q=>
   simp only[size] at bd
   have k:=lead a b _ _ z (by linarith[size_nonneg p,size_nonneg q])
   simp only[eval,k.1,ih q (by linarith[abs_nonneg a,abs_nonneg b]) k.2]
#print axioms real_of_radix
end SphericalDesigns.Mask

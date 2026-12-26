import SphericalDesigns.WindMasks.Profile
import SphericalDesigns.WindMasks.Radix
namespace SphericalDesigns.Mask
def collectZ(x:ℤ)(g h:ℤ):ZWord→ℤ
 | []=>0
 | c::p=>c*8^(p.length+1)*g+collectZ x h (10*x*h-64*g) p
theorem collectZ_eq(x:ℤ)(p g h:ZWord):
 zeval x (collect g h p)=collectZ x (zeval x g) (zeval x h) p:=by
 induction p generalizing g h with
 |nil=>rfl
 |cons a t ih=>simp only[collect,zadd,zscale,collectZ,ih,next,zlin,zero_add];ring_nf
theorem dimnext(g h:ZWord):size (next g h)≤10*size h+64*size g:=by
 have e:=size_add (lin 0 10 h) (scale (-64) g); have e':=size_lin 0 10 h
 rw[size_scale] at e
 norm_num at e e'
 exact e.trans (by linarith)
theorem collect_size(k:ℕ)(p g h:ZWord)(e:size g≤(16:ℤ)^k)(f:size h≤16^(k+1)):
 size (collect g h p)≤16^(k+p.length)*size p:=by
 induction p generalizing k g h with
 |nil=>simp[collect,size]
 |cons a t ih=>
  have l:size (next g h)≤16^(k+1+1):=by
   have h1:=dimnext g h;simp only[pow_succ] at f ⊢
   linarith[show (0:ℤ)≤16^k by positivity]
  have z:=ih (k+1) h (next g h) f l
  have y:=size_add (scale (a*8^(t.length+1)) g) (collect h (next g h) t)
  rw[size_scale,abs_mul,abs_of_nonneg (show (0:ℤ)≤8^(t.length+1) by positivity)] at y
  have monot: (8:ℤ)^(t.length+1)≤16^(t.length+1):=pow_le_pow_left₀ (by decide) (by decide) _
  have t0:=mul_le_mul (mul_le_mul_of_nonneg_left monot (abs_nonneg a)) e (size_nonneg g) (by positivity:0≤|a| *16^(t.length+1))
  simp only[collect,List.length_cons,size,pow_add,pow_one] at y z t0 ⊢
  nlinarith
theorem word_binding {p m:ZWord}{B:ℤ}(bp:0<B)
 (bound:(16:ℤ)^p.length*size p+size m<B)(value:collectZ B 1 (5*B) p=zeval B m)(x:ℝ):
 eval x m=8^p.length*src 0 x p:=by
 have z:=collect_size 0 p [1] [0,5] (by decide) (by decide)
 rw[Nat.zero_add] at z
 rw[←word_exact];symm
 apply real_of_radix bp _ _ (by change size (collect [1] [0,5] p)+size m<B;linarith)
 rw[word,collectZ_eq];simpa only[zeval,zero_mul,mul_zero,zero_add,add_zero,mul_comm B (5:ℤ)] using value
#print axioms word_binding
end SphericalDesigns.Mask

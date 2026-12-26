import SphericalDesigns.WindMasks.Radix
import SphericalDesigns.WindMasks.Targets
namespace SphericalDesigns.Mask
theorem zmul(x:ℤ)(p q:ZWord):zeval x (mul p q)=zeval x p*zeval x q:=by
 induction p with
 |nil=>simp[mul,zeval]
 |cons a t ih=>simp only[mul,zadd,zscale,zeval,ih];ring
theorem size_mul(p q:ZWord):size (mul p q)≤size p*size q:=by
 induction p with
 |nil=>simp[mul,size]
 |cons a t ih=>
  have h:=size_add (scale a q) (0::mul t q)
  simp only[size_scale,size,abs_zero,zero_add] at h
  change size (add (scale a q) (0::mul t q))≤(|a|+size t)*size q
  linarith only[h,ih]
theorem ztwist(x:ℤ)(p:ZWord):zeval x (Coefficients.twist p)=zeval (-x) p:=by
 induction p with
 |nil=>rfl
 |cons h t ih=>simp only[Coefficients.twist,zeval,zscale,ih];ring
theorem size_twist(p:ZWord):size (Coefficients.twist p)=size p:=by
 induction p with
 |nil=>rfl
 |cons a t ih=>simp only[Coefficients.twist,size,size_scale,abs_neg,abs_one,one_mul,ih]
inductive Formula where
 | lit (p:ZWord)
 | plus (f g:Formula)
 | prod (f g:Formula)
 | times (a:ℤ)(f:Formula)
 | shift (f:Formula)
 | mirror (f:Formula)
namespace Formula
def word:Formula→ZWord
 | lit p=>p
 | plus f g=>add f.word g.word
 | prod f g=>mul f.word g.word
 | times a f=>scale a f.word
 | shift f=>0::f.word
 | mirror f=>Coefficients.twist f.word
def cap:Formula→ℤ
 | lit p=>size p
 | plus f g=>f.cap+g.cap
 | prod f g=>f.cap*g.cap
 | times a f=>|a| * f.cap
 | shift f=>f.cap
 | mirror f=>f.cap
def calcZ(x:ℤ):Formula→ℤ
 | lit p=>zeval x p
 | plus f g=>calcZ x f+calcZ x g
 | prod f g=>calcZ x f*calcZ x g
 | times a f=>a*calcZ x f
 | shift f=>x*calcZ x f
 | mirror f=>calcZ (-x) f
theorem cap_bound (f:Formula):size f.word≤f.cap:=by
 induction f with
 |lit p=>rfl
 |plus f g hf hg=>exact (size_add _ _).trans (add_le_add hf hg)
 |prod f g hf hg=>exact (size_mul _ _).trans (mul_le_mul hf hg (size_nonneg _) ((size_nonneg _).trans hf))
 |times a f hf=>simpa only[word,cap,size_scale] using mul_le_mul_of_nonneg_left hf (abs_nonneg a)
 |shift f ih=>simpa[word,cap,size] using ih
 |mirror f ih=>simpa only[word,cap,size_twist] using ih
theorem calc_exact(x:ℤ)(f:Formula):zeval x f.word=calcZ x f:=by
 induction f generalizing x <;>simp_all only[word,calcZ,zadd,zmul,zscale,zeval,zero_add,ztwist]
theorem compiled {B:ℤ}(f:Formula)(p:ZWord)(bp:0<B)(h:f.cap+size p<B)(v:calcZ B f=zeval B p)(x:ℝ):
 eval x f.word=eval x p:=real_of_radix bp _ _ (by linarith[f.cap_bound]) ((calc_exact B f).trans v) x
end Formula
end SphericalDesigns.Mask

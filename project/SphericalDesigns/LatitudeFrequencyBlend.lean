import SphericalDesigns.LatitudeBeta
namespace SphericalDesigns.Construction.Latitude
open Real Set
noncomputable section
def pairAt (a x:ℝ)(g:ℝ→ℂ):ℂ × ℂ:=
   twoInverse (1/2) (a*x) (a*x-a) (g (a*x)) (g (a*x-a))
def combine (w:ℝ)(a b:ℂ × ℂ):ℂ × ℂ:=
   ⟨(w:ℂ)*a.1+(1-w:ℝ)*b.1,(w:ℂ)*a.2+(1-w:ℝ)*b.2⟩
def kernelPair (a x:ℝ)(g:ℝ→ℂ):ℂ × ℂ:=
   combine (blend x) (pairAt a x g) (pairAt a (x+1) g)
lemma pair_solves {a:ℝ}(d:sin (a/2)≠0)(x:ℝ)(g:ℝ→ℂ):
    let q:=pairAt a x g
    linFrequency (1/2) (a*x) q.1 q.2=g (a*x) ∧
    linFrequency (1/2) (a*x-a) q.1 q.2=g (a*x-a):=by
  exact twoInverse_both (r:=1/2) (u:=a*x) (p:=a*x-a) (by norm_num) (by simpa only[show 1/2*(a*x-(a*x-a))=a/2 by ring] using d) ..
lemma lin_combine (w r u:ℝ)(v q:ℂ × ℂ):
    linFrequency r u (combine w v q).1 (combine w v q).2=
      (w:ℂ)*linFrequency r u v.1 v.2+(1-w:ℝ)*linFrequency r u q.1 q.2:=by
  unfold linFrequency combine;dsimp;ring
/-- The article's actual smooth blend still solves all required integer
aliases simultaneously, including near the point where the chosen pair
changes. No separate assumption that an order occurs in one chosen pair. -/
theorem every_alias {a x:ℝ}(trans:1<a*(1-1/20))(d:sin (a/2)≠0)
    (xc:x∈Icc (-(1/2):ℝ) (1/2))(g:ℝ→ℂ)(k:ℤ)(wanted:|a*(x+k)|≤1):
    let q:=kernelPair a x g
    linFrequency (1/2) (a*(x+k)) q.1 q.2=g (a*(x+k)):=by
  have ap:1<a:=by linarith
  have w:=abs_le.mp wanted
  have rr: -1 < x+(k:ℝ) ∧ x+(k:ℝ)<1:=by
    constructor
    · by_contra! hn;nlinarith only[w.1,ap,mul_le_mul_of_nonneg_left hn (show 0≤a by linarith)]
    · by_contra! hn;nlinarith only[w.2,ap,mul_le_mul_of_nonneg_left hn (show 0≤a by linarith)]
  have kl:(-2:ℤ)<k:=by exact_mod_cast (show (-2:ℝ)<(k:ℝ) by linarith[xc.2,rr.1])
  have kh:k<(2:ℤ):=by exact_mod_cast (show (k:ℝ)<2 by linarith[xc.1,rr.2])
  have p:=pair_solves d x g;have s:=pair_solves d (x+1) g
  dsimp only[kernelPair];rw[lin_combine]
  interval_cases k
  · norm_num only[Int.cast_neg,Int.cast_one,neg_mul] at w ⊢
    have t:1/20≤x:=by
      by_contra! z;nlinarith only[trans,w.1,mul_lt_mul_of_pos_left z (show 0<a by linarith)]
    rw[blend_high t,show a*(x+-1)=a*x-a by ring,p.2];push_cast;ring
  · norm_num only[Int.cast_zero,add_zero] at w ⊢
    have e:a*(x+1)-a=a*x:=by ring
    dsimp only at s;rw[e] at s
    rw[p.1,s.2];push_cast;ring
  · norm_num only[Int.cast_one] at w ⊢
    have t:x≤ -(1/20):=by
      by_contra! z;nlinarith only[trans,w.2,mul_lt_mul_of_pos_left z (show 0<a by linarith)]
    rw[blend_low t,s.1];push_cast;ring
end
end SphericalDesigns.Construction.Latitude

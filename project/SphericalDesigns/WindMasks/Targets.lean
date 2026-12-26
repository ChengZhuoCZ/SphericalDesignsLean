import SphericalDesigns.WindMasks.Coefficients
import SphericalDesigns.WindMasks.Point
namespace SphericalDesigns.Mask
namespace Coefficients
def squares (p q:ZWord):ZWord:=add (mul p p) (mul q q)
def u:ZWord:=0::squares mone mtwo
def w:ZWord:=0::squares (scale 29 mone.tail) (scale 118 mtwo.tail)
def weights(k:ℕ):ZWord→ZWord
 | []=>[]
 | a::p=>((k:ℤ)*a)::weights (k+1) p
lemma weights_eval(k:ℕ)(p:ZWord)(x:ℝ):eval x (weights k p)=(k:ℝ)*eval x p+x*eval x (dw p):=by
 induction p generalizing k with
 |nil=>simp[weights,eval,dw]
 |cons a t ih=>simp only[weights,eval,dw,eval_add,ih,Int.cast_mul,Int.cast_natCast,Nat.cast_add,Nat.cast_one,Int.cast_zero,zero_add];ring
def slope(p:ZWord):ZWord:=weights 1 p.tail
lemma slope_eval(p:ZWord)(x:ℝ):eval x (slope p)=eval x (dw p):=by
 cases p with
 |nil=>rfl
 |cons a t=>simp only[slope,List.tail_cons,weights_eval,dw,eval_add,eval,Int.cast_zero,Nat.cast_one,one_mul,zero_add]
def z:ZWord:=0::0::0::squares (slope mone) (slope mtwo)
def bb:ZWord:=mul mbase mbase
def con (n:ℤ):ZWord:=[n*den^2]
def twist:ZWord→ZWord
 | []=>[]
 | h::t=>h::scale (-1) (twist t)
theorem eval_twist(p:ZWord)(x:ℝ):eval x (twist p)=eval (-x) p:=by
 induction p with
 |nil=>rfl
 |cons h t ih=>simp only[twist,eval,eval_scale,Int.cast_neg,Int.cast_one,ih];ring
def tb:ZWord:=add (con 105) (scale (-100) bb)
def tz:ZWord:=add (con (4*310^2)) (scale (-10000) z)
def tum:ZWord:=add (scale 1000 (add u bb)) (con (-985))
def tur:ZWord:=add (scale 1000 u) (con (-985))
def twm:ZWord:=add (scale 1000 (add w (scale 10000 bb))) (con (-985*10000))
def twr:ZWord:=add (scale 1000 w) (con (-985*10000))
def tneg:ZWord:=add (con (10000*310^2)) (scale (10^8) (twist (add (scale (10000*310^2) u) (add (scale (310^2) w) (scale 10000 z)))))
end Coefficients
end SphericalDesigns.Mask

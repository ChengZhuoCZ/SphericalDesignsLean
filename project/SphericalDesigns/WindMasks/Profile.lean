import SphericalDesigns.WindMasks.Words
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Analysis.Calculus.Deriv.Polynomial
namespace SphericalDesigns.Mask
open Polynomial
noncomputable section
set_option maxHeartbeats 1600000
/-- Untrusted calculation (integer polynomials in ascending powers); the
next two equations identify it with the author's actual Chebyshev table. -/
def next (g h:ZWord):ZWord:=add (lin 0 10 h) (scale (-64) g)
def collect (g h:ZWord):List ℤ→ZWord
 | []=>[]
 | c::p=>add (scale (c*8^(p.length+1)) g) (collect h (next g h) p)
def cheb (j:ℕ)(x:ℝ):ℝ:=(Chebyshev.T ℝ (j:ℤ)).eval (5*x/8)
def src(k:ℕ)(x:ℝ):List ℤ→ℝ
 | []=>0
 | c::p=>(c:ℝ)*cheb k x+src (k+1) x p
lemma cheb_step(j:ℕ)(x:ℝ):cheb (j+2) x=2*(5*x/8)*cheb (j+1) x-cheb j x:=by
 simp only[cheb,Nat.cast_add,Nat.cast_ofNat,Nat.cast_one,Chebyshev.T_add_two,Polynomial.eval_sub,Polynomial.eval_mul,Polynomial.eval_ofNat,Polynomial.eval_X]
lemma collect_eval(x:ℝ)(p:List ℤ)(k:ℕ)(g h:ZWord)(eg:eval x g=8^k*cheb k x)(eh:eval x h=8^(k+1)*cheb (k+1) x):
 eval x (collect g h p)=8^(k+p.length)*src k x p:=by
 induction p generalizing k g h with
 |nil=>simp[collect,eval,src]
 |cons c p ih=>
  have ez:eval x (next g h)=8^(k+1+1)*cheb (k+1+1) x:=by
    simp only[next,eval_add,eval_lin,eval_scale,eg,eh,Int.cast_zero,Int.cast_ofNat,Int.cast_neg,zero_add,cheb_step,show k+1+1=k+2 by omega]
    simp only[pow_add,pow_one];ring
  rw[collect,eval_add,eval_scale,eg,ih (k+1) h (next g h) eh ez]
  simp only[Int.cast_mul,Int.cast_pow,Int.cast_ofNat,List.length_cons,src,pow_add,pow_one];ring
def word(p:List ℤ):ZWord:=collect [1] [0,5] p
lemma word_exact (p:List ℤ)(x:ℝ):eval x (word p)=8^p.length*src 0 x p:=by
 simpa only[Nat.zero_add,word] using collect_eval x p 0 [1] [0,5]
  (by norm_num[eval,cheb]) (by norm_num[eval,cheb];ring)
def dw:ZWord→ZWord
 | []=>[]
 | _::p=>add p (0::dw p)
lemma deriv_word(p:ZWord)(x:ℝ):HasDerivAt (fun y=>eval y p) (eval x (dw p)) x:=by
 induction p with
 |nil=>simpa only[eval,dw] using hasDerivAt_const x (0:ℝ)
 |cons a t ih=>
  have z:=((hasDerivAt_id x).mul ih).const_add (a:ℝ)
  convert z using 1 <;>simp only[dw,eval_add,eval,Int.cast_zero,id_eq,one_mul,zero_add]
#print axioms word_exact
#print axioms deriv_word
end
end SphericalDesigns.Mask

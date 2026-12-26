import SphericalDesigns.LatitudeBoxFFT
import SphericalDesigns.Interval.FastBoxes
namespace SphericalDesigns.Construction.BoxFFT
open Complex Finset SphereCert.Support Real
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1600000
def narrow (small large:ZBox):Prop:=large.lo≤small.lo ∧ small.hi≤large.hi
instance (a b:ZBox):Decidable (narrow a b):=by unfold narrow;infer_instance
def covers (small large:Box):Prop:=narrow small.re large.re ∧ narrow small.im large.im
instance (a b:Box):Decidable (covers a b):=by unfold covers;infer_instance
lemma widen {q:ℤ}{a b:Box}{v:ℂ}(h:covers a b)(u:Holds q a v):Holds q b v:=by
  exact ⟨⟨(Int.cast_le.mpr h.1.1).trans u.1.1,u.1.2.trans (Int.cast_le.mpr h.1.2)⟩,⟨(Int.cast_le.mpr h.2.1).trans u.2.1,u.2.2.trans (Int.cast_le.mpr h.2.2)⟩⟩
def butterfly(q:ℤ)(e wi o:Box):Box:=addB e (mulB q wi o)
theorem boxedStack {T:ℕ}{q:ℤ}(qp:0<q)(f:ℕ→ℂ)(z:ℕ→ℕ→ℕ→Box)(tw:ℕ→ℕ→Box)
  (base:∀p<2^T,Holds q (z 0 p 0) (f p))
  (ht:∀n<T,∀k<2^(n+1),Holds q (tw n k) (w (n+1)^k))
  (pass:∀n<T,∀p<2^(T-(n+1)),∀k<2^(n+1),covers
    (butterfly q (z n p (k%2^n)) (tw n k) (z n (p+2^(T-(n+1))) (k%2^n))) (z (n+1) p k)):
  ∀k<2^T,Holds q (z T 0 k) (eval T f k):=by
  intro k hk
  have rule:=verifyStack qp f z tw base ht (fun n hn p hp j hj u v wt hu hv hw=>
      widen (pass n hn p hp j hj) (hadd hu (hmul qp hw hv))) T le_rfl 0 (by simp) k hk
  simpa using rule
def precision:ℕ:=10^20
def B:ℤ:=precision
theorem bpos:0<B:=by decide
def piCell:ZBox:=⟨314159265358979323846,314159265358979323847⟩
theorem pih:piCell.Holds B Real.pi:=by
  norm_num only[piCell,ZBox.Holds,B,precision,Nat.cast_pow,Nat.cast_ofNat,Int.cast_natCast,Int.cast_ofNat,Int.natCast_pow]
  constructor <;> linarith only [pi_gt_d20,pi_lt_d20]
def ang:ZBox:=divPos piCell 512
def trig30 (b:ZBox):ZBox×ZBox:=
  let f:=trigScan B b 39
  (padOne f.2.1,padOne f.2.2)
def firstRoot:Box:=⟨(trig30 ang).2,negB (trig30 ang).1⟩
theorem first_ok:Holds B firstRoot (w 10):=by
  let t:=Real.pi/512
  have h:ang.Holds B t:=divPos_sound (by decide:0<(512:ℤ)) pih
  have z:=verifiedTrig (n:=39) (b:=precision) (by decide) h (by dsimp[t];positivity) (by dsimp[t];linarith[pi_lt_four]) (by decide)
  have eq:w 10=Complex.exp (-(t:ℂ)*I):=by
    unfold w root; rw[←Complex.exp_neg];congr 1;dsimp[t];push_cast;norm_num;ring
  rw[eq,Complex.exp_mul_I];unfold Holds firstRoot;simp only[Complex.cos_neg,Complex.sin_neg,←Complex.ofReal_cos,←Complex.ofReal_sin,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im,Complex.neg_re,Complex.neg_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_im,Complex.I_re,mul_one,mul_zero,sub_zero,zero_add,add_zero,neg_zero]
  simp only[trig30,trigScan_eq];exact ⟨z.2,negB_sound z.1⟩
def oneB:Box:=⟨⟨B,B⟩,⟨0,0⟩⟩
lemma one_ok:Holds B oneB 1:=by simp[Holds,ZBox.Holds,oneB]
def rootPow (a:Box): List Bool→Box
  | []=>oneB
  | h::t=>let p:=rootPow (mulB B a a) t
          if h then mulB B p a else p
lemma pow_ok {a:Box}{x:ℂ}(ha:Holds B a x)(bits:List Bool):
    Holds B (rootPow a bits) (x^(expBits bits)):=by
  induction bits generalizing a x with
  | nil=>simpa[rootPow,expBits] using one_ok
  | cons b t ih=>
    have v:=ih (hmul bpos ha ha)
    have e:x^(2*expBits t)=(x*x)^(expBits t):=by rw[pow_mul,pow_two]
    cases b with
    | false=>simpa only[rootPow,Bool.false_eq_true,ite_false,expBits,Nat.add_zero,e] using v
    | true=>simpa only[rootPow,ite_true,expBits,pow_succ,e] using hmul bpos v ha
lemma downW (n d:ℕ):w (n+d)^(2^d)=w n:=by
  induction d with
  |zero=>simp
  |succ d ih=>rw[Nat.add_succ,pow_succ',pow_mul,squareW,ih]
theorem twiddle (n k:ℕ)(hn:n<10)(bits:List Bool)(eq:expBits bits=2^(10-(n+1))*k):
    Holds B (rootPow firstRoot bits) (w (n+1)^k):=by
  have u:=pow_ok first_ok bits
  have b:=downW (n+1) (10-(n+1)); rw[show n+1+(10-(n+1))=10 by omega] at b
  rwa[eq,pow_mul,b] at u
end
end SphericalDesigns.Construction.BoxFFT

import SphericalDesigns.LatitudeManuscriptSign
import SphericalDesigns.Interval.AnalyticToCells
namespace SphericalDesigns.Construction.BoxFFT
open Complex Finset SphereCert.Support
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1200000
structure Box where
  re : ZBox
  im : ZBox
deriving DecidableEq,Repr
def Holds (q:ℤ)(b:Box)(z:ℂ):Prop:=b.re.Holds q z.re ∧ b.im.Holds q z.im
def addB (u v:Box):Box:=⟨plusB u.re v.re,plusB u.im v.im⟩
def mulB (q:ℤ)(u v:Box):Box:=
  ⟨plusB (mulOut q u.re v.re) (negB (mulOut q u.im v.im)),plusB (mulOut q u.re v.im) (mulOut q u.im v.re)⟩
lemma hadd {q:ℤ}{u v:Box}{a b:ℂ}(ha:Holds q u a)(hb:Holds q v b):Holds q (addB u v) (a+b):=
  ⟨plusB_sound ha.1 hb.1,plusB_sound ha.2 hb.2⟩
lemma hmul {q:ℤ}(p:0<q){u v:Box}{a b:ℂ}(ha:Holds q u a)(hb:Holds q v b):Holds q (mulB q u v) (a*b):=by
  refine ⟨?_,plusB_sound (mulOut_sound p ha.1 hb.2) (mulOut_sound p ha.2 hb.1)⟩
  simpa only[Complex.mul_re,sub_eq_add_neg] using plusB_sound (mulOut_sound p ha.1 hb.1) (negB_sound (mulOut_sound p ha.2 hb.2))
/-- Negative-exponent Fourier root, exactly as in the physical DFT. -/
def w(n:ℕ):ℂ:=(root (2^n))⁻¹
lemma periodicW(n:ℕ):w n^(2^n)=1:=by
  unfold w root;rw[inv_pow,(Complex.isPrimitiveRoot_exp (2^n) (by positivity)).pow_eq_one,inv_one]
lemma squareW(n:ℕ):w (n+1)^2=w n:=by
  unfold w root;rw[inv_pow,←Complex.exp_nat_mul];congr 2
  push_cast;rw[pow_succ];ring
lemma modW(n k:ℕ):w n^(k%(2^n))=w n^k:=by
  conv_rhs => rw[←Nat.mod_add_div k (2^n),pow_add,pow_mul,periodicW,one_pow,mul_one]
def eval(n:ℕ)(f:ℕ→ℂ)(k:ℕ):ℂ:=∑i∈range (2^n),f i*(w n^k)^i
lemma double_sum (f:ℕ→ℂ)(n:ℕ): (∑j∈range (2*n),f j)=∑j∈range n,(f (2*j)+f (2*j+1)):=by
  induction n with
  | zero=>simp
  | succ n ih=>rw[Nat.mul_succ,Finset.sum_range_succ,Finset.sum_range_succ,ih,Finset.sum_range_succ];ring
theorem even_odd (n k:ℕ)(f:ℕ→ℂ):
    eval (n+1) f k=eval n (fun i=>f (2*i)) (k%2^n)+w (n+1)^k*eval n (fun i=>f (2*i+1)) (k%2^n):=by
  have p:(w (n+1)^k)^2=w n^k:=by rw[←pow_mul,Nat.mul_comm k 2,pow_mul,squareW]
  unfold eval;rw[pow_succ',double_sum,modW,Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl;intro i _
  rw[pow_succ,pow_mul,p];ring
/-- A full level stack can be generated externally. Only these local comparisons
are trusted after decidable verification; atan/trig and candidate FFT outputs
must still be supplied with their independently checked bounds. -/
theorem verifyStack {T:ℕ}{q:ℤ}(qp:0<q)(f:ℕ→ℂ)(z:ℕ→ℕ→ℕ→Box)(tw:ℕ→ℕ→Box)
  (base:∀p<2^T,Holds q (z 0 p 0) (f p))
  (ht:∀n<T,∀k<2^(n+1),Holds q (tw n k) (w (n+1)^k))
  (step:∀n<T,∀p<2^(T-(n+1)),∀k<2^(n+1),∀u v vtw:ℂ,
      Holds q (z n p (k%2^n)) u → Holds q (z n (p+2^(T-(n+1))) (k%2^n)) v →
      Holds q (tw n k) vtw → Holds q (z (n+1) p k) (u+vtw*v)):
  ∀n≤T,∀p<2^(T-n),∀k<2^n,Holds q (z n p k)
     (eval n (fun i=>f (p+2^(T-n)*i)) k):=by
  intro n;induction n with
  | zero=>intro _ p ph k kh;have ek:k=0:=by simpa using kh
          subst k;simpa[eval] using base p (by simpa using ph)
  | succ n ih=>
    intro nt p ph k kh
    have nl:n<T:=by omega
    let S:=2^(T-(n+1))
    have ss:2^(T-n)=2*S:=by dsimp[S]; rw[show T-n=T-(n+1)+1 by omega,pow_succ']
    have pk:k%2^n<2^n:=Nat.mod_lt _ (by positivity)
    have ph1:p<2^(T-n):=by rw[ss];change p<S at ph;omega
    have ph2:p+S<2^(T-n):=by rw[ss];change p<S at ph;omega
    rw[even_odd];apply step n nl p ph k kh _ _ _ ?_ ?_ (ht n nl k kh)
    · convert ih (by omega) p ph1 _ pk using 4;rename_i i
      rw[ss];dsimp[S];ring
    · convert ih (by omega) (p+S) ph2 _ pk using 4;rename_i i
      rw[ss];dsimp[S];ring
end
end SphericalDesigns.Construction.BoxFFT

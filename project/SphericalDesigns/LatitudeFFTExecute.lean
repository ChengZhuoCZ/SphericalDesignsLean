import SphericalDesigns.LatitudeFFTArithmetic
namespace SphericalDesigns.Construction.BoxFFT
open Complex Real Finset SphereCert.Support
open Latitude.Kernel
noncomputable section
set_option maxRecDepth 50000
set_option maxHeartbeats 1400000
def bits : ℕ→ℕ→List Bool
  | 0,_ => []
  | b+1,k => decide (k%2=1)::bits b (k/2)
theorem bits_correct (n k:ℕ)(hk:k<2^n):expBits (bits n k)=k:=by
  induction n generalizing k with
  | zero=>have:k=0:=by simpa using hk
          simp[bits,expBits,this]
  | succ n ih=>rw[bits,expBits,ih (k/2) (by rw[pow_succ] at hk;omega)]
               by_cases odd:k%2=1 <;>simp[odd] <;>omega
def tw (n k:ℕ):Box:=rootPow firstRoot (bits 10 (2^(10-(n+1))*k))
lemma tw_ok (n:ℕ)(hn:n<10)(k:ℕ)(hk:k<2^(n+1)):Holds B (tw n k) (w (n+1)^k):=by
  apply twiddle n k hn _ (bits_correct 10 _ ?_)
  calc
   _ < 2^(10-(n+1))*2^(n+1):=Nat.mul_lt_mul_of_pos_left hk (by positivity)
   _ = _:=by rw[←pow_add,show 10-(n+1)+(n+1)=10 by omega]
def memo {d:ℕ}(f:Fin d→Box):Fin d→Box:=
  let z:=Array.ofFn f
  fun k=>z[k.val]'(by simp[z])
lemma memo_id {d:ℕ}(f:Fin d→Box)(k:Fin d):memo f k=f k:=by simp[memo]
def twMemo(n:ℕ):Fin (2^(n+1))→Box:=memo (fun k=>tw n k.val)
def run : (n:ℕ)→(ℕ→Box)→Fin (2^n)→Box
  | 0,input => fun _=>input 0
  | n+1,input => let ev:=memo (run n (fun j=>input (2*j)))
                 let od:=memo (run n (fun j=>input (2*j+1)))
                 let tws:=twMemo n
                 fun k=>let low:Fin (2^n):=⟨k.val%(2^n),Nat.mod_lt _ (by positivity)⟩
                        butterfly B (ev low) (tws k) (od low)
theorem run_ok (n:ℕ)(hn:n≤10)(input:ℕ→Box)(f:ℕ→ℂ)(h:∀k<2^n,Holds B (input k) (f k))(k:Fin (2^n)):
    Holds B (run n input k) (eval n f k.val):=by
  induction n generalizing input f with
  | zero=>simpa[run,eval] using h 0 (by norm_num)
  | succ n ih=>
    rw[even_odd];unfold run;simp only[memo_id,twMemo]
    apply hadd
    · exact ih (by omega) _ (fun j=>f (2*j)) (fun j hj=>h _ (by rw[pow_succ'];omega)) _
    · apply hmul bpos (tw_ok n (by omega) _ k.isLt)
      exact ih (by omega) _ (fun j=>f (2*j+1)) (fun j hj=>h _ (by rw[pow_succ'];omega)) _
def normOut (b:Box)(n:ℕ):Box:=⟨divPos b.re n,divPos b.im n⟩
theorem norm_out {b:Box}{z:ℂ}(h:Holds B b z){n:ℕ}(hp:0<n): Holds B (normOut b n) ((n:ℂ)⁻¹*z):=by
  have d:0<(n:ℤ):=by exact_mod_cast hp
  change (divPos b.re n).Holds B _ ∧ (divPos b.im n).Holds B _
  have ni:(n:ℂ)⁻¹=(((n:ℝ)⁻¹:ℝ):ℂ):=by push_cast;rfl
  have rz: ((n:ℂ)⁻¹*z).re=z.re/n:=by rw[ni,Complex.mul_re];simp only[Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,div_eq_inv_mul]
  have iz: ((n:ℂ)⁻¹*z).im=z.im/n:=by rw[ni,Complex.mul_im];simp only[Complex.ofReal_re,Complex.ofReal_im,zero_mul,add_zero,div_eq_inv_mul]
  rw[rz,iz];exact ⟨by simpa using divPos_sound d h.1,by simpa using divPos_sound d h.2⟩
/-- All 1024 outputs on the actual FFT grid, linked to the exact sign convention. -/
theorem samples_ok {f:ℝ→ℂ}(hf:Continuous f)(input:ℕ→Box)
 (h:∀k<1024,Holds B (input k) (Operator.period f hf ((k/1024:ℝ):AddCircle (1:ℝ))))(k:Fin 1024):
 Holds B (normOut (run 10 input k) 1024) (Operator.sample f hf 1024 (k:ℤ)):=by
 let F:=fun j:ℕ=>Operator.period f hf ((j/1024:ℝ):AddCircle (1:ℝ))
 have v:=run_ok 10 le_rfl input F h k
 apply (show (Operator.sample f hf 1024 (k:ℤ))=(1024:ℂ)⁻¹*(eval 10 F k.val) by
   unfold Operator.sample eval;norm_num only[Nat.reducePow,Nat.cast_ofNat];congr 1
   apply Finset.sum_congr rfl;intro j _
   change F j * (root 1024 ^ (-(k.val:ℤ)))^j=F j*((root 1024)⁻¹^k.val)^j
   simp only[zpow_neg,zpow_natCast,inv_pow]) ▸ norm_out v (by decide:0<1024)
end
end SphericalDesigns.Construction.BoxFFT

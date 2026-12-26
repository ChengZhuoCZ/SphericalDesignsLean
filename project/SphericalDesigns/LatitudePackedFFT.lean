import SphericalDesigns.LatitudeDC.Roots
import SphericalDesigns.LatitudeFFTExecute
namespace SphericalDesigns.Construction.BoxFFT.Packed
open Real Complex Finset SphereCert.Support Latitude.Kernel
/-- Integer serialization only. Even malformed proposals can never establish a
false enclosure: every component is checked against its two exact predecessors. -/
def word(w:Array ℕ)(j:ℕ):ℤ×ℤ:=
 let u:=w[j/32]! >>> ((j%32)*114)
 (Int.ofNat (u%2^57)-2^56,Int.ofNat ((u >>> 57)%2^57)-2^56)
def rad(n:ℕ):ℤ:=if n=0 then 120000000 else 480000000*3^(n-1)
def rect(b r:ℤ):ZBox:=⟨b*100000000-r,b*100000000+r⟩
def cell(z:Array ℕ)(n j:ℕ):Box:=let u:=word z j;⟨rect u.1 (rad n),rect u.2 (rad n)⟩
def tw(n k:ℕ):Box:=DC.rot (2^(10-(n+1))*k)
def check(n:ℕ)(prev cur:Array ℕ)(j:ℕ):Bool:=
 let k:=j%2^(n+1); let p:=j/2^(n+1)
 decide (covers (butterfly B (cell prev n (p*2^n+k%2^n)) (tw n k)
    (cell prev n ((p+2^(10-(n+1)))*2^n+k%2^n))) (cell cur (n+1) j))
theorem tw_ok (n k:ℕ)(hn:n<10)(hk:k<2^(n+1)):Holds B (tw n k) (w (n+1)^k):=by
 have hh:n+1+(10-(n+1))=10:=by omega
 have sz:2^(10-(n+1))*2^(n+1)=1024:=by rw[←pow_add,Nat.add_comm,hh];decide
 have sm:2^(10-(n+1))*k<1024:=by rw[←sz];exact Nat.mul_lt_mul_of_pos_left hk (by positivity)
 have u:=DC.rot_ok (2^(10-(n+1))*k) sm
 have v:=downW (n+1) (10-(n+1));rw[hh] at v
 simpa only[tw,pow_mul,v] using u
set_option maxRecDepth 8192 in
set_option maxHeartbeats 2000000 in
theorem apply_stack (f:ℝ→ℂ)(hf:Continuous f)(Z:ℕ→Array ℕ)
 (base:∀j<1024,Holds B (cell (Z 0) 0 j) (Operator.period f hf ((j/1024:ℝ):AddCircle (1:ℝ))))
 (pass:∀n<10,∀j:Fin 1024,check n (Z n) (Z (n+1)) j.val=true)(k:Fin 1024):
 Holds B (normOut (cell (Z 10) 10 k.val) 1024) (Operator.sample f hf 1024 (k:ℤ)):=by
 let F:=fun j:ℕ=>Operator.period f hf ((j/1024:ℝ):AddCircle (1:ℝ))
 let z:=fun n p k:ℕ=>cell (Z n) n (p*2^n+k)
 have hb:∀j<2^10,Holds B (z 0 j 0) (F j):=by intro j hj;simpa[z] using base j hj
 have hs:∀n<10,∀p<2^(10-(n+1)),∀l<2^(n+1),covers
  (butterfly B (z n p (l%2^n)) (tw n l) (z n (p+2^(10-(n+1))) (l%2^n))) (z (n+1) p l):=by
  intro n hn p hp l hl
  have pp:0<2^(n+1):=by positivity
  have eq:2^(10-(n+1))*2^(n+1)=1024:=by rw[←pow_add,show 10-(n+1)+(n+1)=10 by omega];decide
  have up:p*2^(n+1)+l<(p+1)*2^(n+1):=by rw[Nat.add_mul,one_mul];omega
  have ou:(p+1)*2^(n+1)≤1024:=by rw[←eq];exact Nat.mul_le_mul_right _ hp
  let j:Fin 1024:=⟨p*2^(n+1)+l,up.trans_le ou⟩
  have h:=of_decide_eq_true (pass n hn j)
  have dv:(p*2^(n+1)+l)/2^(n+1)=p:=by rw[Nat.mul_comm p, Nat.mul_add_div pp,Nat.div_eq_of_lt hl,Nat.add_zero]
  have md:(p*2^(n+1)+l)%2^(n+1)=l:=by rw[Nat.mul_comm p,Nat.mul_add_mod,Nat.mod_eq_of_lt hl]
  simpa only[j,z,dv,md] using h
 have u:=boxedStack (T:=10) bpos F z tw hb (fun n hn l hl=>tw_ok n l hn hl) hs k.val k.isLt
 apply (show (Operator.sample f hf 1024 (k:ℤ))=(1024:ℂ)⁻¹*(eval 10 F k.val) by
   unfold Operator.sample eval;norm_num only[Nat.reducePow,Nat.cast_ofNat];congr 1
   apply Finset.sum_congr rfl;intro j _
   change F j * (root 1024 ^ (-(k.val:ℤ)))^j=F j*((root 1024)⁻¹^k.val)^j
   simp only[zpow_neg,zpow_natCast,inv_pow]) ▸ norm_out (by simpa only[z,Nat.zero_mul,Nat.zero_add] using u) (by decide:0<1024)
end SphericalDesigns.Construction.BoxFFT.Packed

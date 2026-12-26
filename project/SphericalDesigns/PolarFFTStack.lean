import SphericalDesigns.LatitudePackedFFT
namespace SphericalDesigns.Construction.BoxFFT.Packed
open Real Complex Finset SphereCert.Support Latitude.Kernel
set_option maxRecDepth 8192
set_option maxHeartbeats 2000000
theorem apply_raw_stack (F:ℕ→ℂ)(Z:ℕ→Array ℕ)
 (base:∀j<1024,Holds B (cell (Z 0) 0 j) (F j))
 (pass:∀n<10,∀j:Fin 1024,check n (Z n) (Z (n+1)) j.val=true)(k:Fin 1024):
 Holds B (normOut (cell (Z 10) 10 k.val) 1024) ((1024:ℂ)⁻¹*eval 10 F k.val):=by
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
 exact norm_out (by simpa only[z,Nat.zero_mul,Nat.zero_add] using u) (by decide:0<1024)
#print axioms apply_raw_stack
end SphericalDesigns.Construction.BoxFFT.Packed

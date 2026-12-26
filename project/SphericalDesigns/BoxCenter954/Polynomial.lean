import SphericalDesigns.BoxCenter954.All
import SphericalDesigns.BoxCenter954.Products
import SphericalDesigns.BoxCenter954.Sizes
import SphericalDesigns.SourceSolve954.PackedPoly
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
open SphericalDesigns.Construction.ExactWordConvolution Polynomial Finset
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
def base:ℕ:=2^128
lemma extract(w i:ℕ):valAt w i=signed base w i:=by
 unfold valAt signed unsigned base
 rw[Nat.shiftRight_eq_div_pow,pow_mul];rfl
lemma radix_shift (n:ℕ):(base-1:ℤ)*zeroOffset base n=(2^127:ℤ)*((base:ℤ)^n-1):=by
 induction n with
 |zero=>simp[zeroOffset]
 |succ n ih=> unfold zeroOffset at ih ⊢;rw[sum_range_succ,pow_succ]
              have half :((base/2:ℕ):ℤ)=2^127:=by decide +kernel
              rw[half] at ih ⊢;linear_combination ih
lemma sh505:zeroOffset base 505=shift 505:=by
 have g:=radix_shift 505
 have h:(base-1:ℤ)*shift 505=(2^127:ℤ)*((base:ℤ)^505-1):=by decide +kernel
 exact mul_left_cancel₀ (show (base-1:ℤ)≠0 by decide +kernel) (g.trans h.symm)
lemma sh1010:zeroOffset base 1010=shift 1010:=by
 have g:=radix_shift 1010
 have h:(base-1:ℤ)*shift 1010=(2^127:ℤ)*((base:ℤ)^1010-1):=by decide +kernel
 exact mul_left_cancel₀ (show (base-1:ℤ)≠0 by decide +kernel) (g.trans h.symm)
lemma eval_field (w:ℕ)(fit:w<base^505)(f:ℕ→ℤ)(h:∀i:Fin 505,valAt w i.val=f i.val):
 (vec 505 f).eval (base:ℤ)=code 505 w:=by
 have e:vec 505 f=vec 505 (signed base w):=by
  unfold vec;apply sum_congr rfl;intro i hi
  rw[←h ⟨i,mem_range.mp hi⟩,extract]
 rw[e,evalWord fit,sh505];rfl
def catK(c:Fin 2)(b:Bool):Fin 3:=
 if b then ⟨if c.val=0 then 0 else 2,by split <;> decide⟩
 else ⟨if c.val=0 then 1 else 0,by split <;> decide⟩
def productPoly(h:Fin 3)(c:Fin 2):Polynomial ℤ:=
 vec 505 (cdata (catK c true).val)*vec 505 (extData h.val 0)+
 vec 505 (cdata (catK c false).val)*vec 505 (extData h.val 1)
/-- Six multiplication identities over long signed words simultaneously
certify all shifted, non-circular polynomial coefficients. -/
theorem all_coef(h:Fin 3)(c:Fin 2):productPoly h c=vec 1010 (signed base RW[h.val*2+c.val]!):=by
 have dc:(∀j:Fin 505,∀v:Fin 3,valAt CW[v.val]! j.val=cdata v.val j.val ∧ (cdata v.val j.val).natAbs≤2^50):=by simpa [Stripe] using wholeK
 have dv:(∀j:Fin 505,∀v:Fin 3,∀k:Fin 2,valAt VW[v.val*2+k.val]! j.val=extData v.val k.val j.val ∧ (extData v.val k.val j.val).natAbs≤2^50):=by simpa [Stripe] using wholeV
 have evK(v:Fin 3): (vec 505 (cdata v.val)).eval (base:ℤ)=code 505 CW[v.val]! :=by
   apply eval_field _ (by simpa only[base,←pow_mul] using cws v)
   exact fun i=>(dc i v).1
 have evV(k:Fin 2):(vec 505 (extData h.val k.val)).eval (base:ℤ)=code 505 VW[h.val*2+k.val]!:=by
   apply eval_field _ (by simpa only[base,←pow_mul] using vws h k)
   exact fun i=>(dv i h k).1
 have eV (i:ℕ)(pi:i<505)(k:Fin 2):|extData h.val k.val i|≤(2:ℤ)^50:=by
  rw[Int.abs_eq_natAbs];exact_mod_cast (dv ⟨i,pi⟩ h k).2
 have eK(i:ℕ)(pi:i<505)(v:Fin 3):|cdata v.val i|≤(2:ℤ)^50:=by
  rw[Int.abs_eq_natAbs];exact_mod_cast (dc ⟨i,pi⟩ v).2
 have check:code 505 CW[(catK c true).val]! * code 505 VW[h.val*2]!+
       code 505 CW[(catK c false).val]! * code 505 VW[h.val*2+1]! = code 1010 RW[h.val*2+c.val]! :=
  of_decide_eq_true (checks h c)
 unfold productPoly
 apply verifyPair (n:=505) (A:=(2:ℤ)^50) (D:=(2:ℤ)^50) (by decide +kernel) (by decide +kernel)
  (fun i hi=>eK i hi _) (fun i hi=>eK i hi _) (fun i hi=>eV i hi 0) (fun i hi=>eV i hi 1)
  (by norm_num) (by decide +kernel)
 have fit:RW[h.val*2+c.val]!<base^1010:=by simpa only[base,←pow_mul] using rws h c
 rw[evK,evK,evV 0,evV 1,evalWord fit,sh1010]
 simpa only[Fin.val_zero,Fin.val_one,Nat.add_zero,code] using check
#print axioms all_coef
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords

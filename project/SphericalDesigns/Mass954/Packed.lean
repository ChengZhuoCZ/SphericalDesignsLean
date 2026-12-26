import SphericalDesigns.Mass954.FastNorm
import SphericalDesigns.Mass954.Data
import SphericalDesigns.Source954.Z10
import SphericalDesigns.SourceSolve954.PackedPoly
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open ExactWordConvolution Polynomial Finset SphericalDesigns.Construction.BoxFFT
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536
def B104:ℕ:=2^104
/-- Exact linear-work evaluation of a packed integer polynomial. No per-coordinate
native arithmetic and no numerical assertion trusted. -/
abbrev scan := Fast.scan
theorem scan_spec(B:ℤ)(f:ℕ→ℤ)(n:ℕ):
 (scan B f n).1=∑i∈range n,f i*B^i ∧ (scan B f n).2=B^n:=by
 induction n with
 |zero=>simp[scan,Fast.scan]
 |succ n ih=>change (Fast.scan B f n).1+(Fast.scan B f n).2*f n=_ ∧ (Fast.scan B f n).2*B=_
             rw[sum_range_succ,pow_succ,ih.1,ih.2];constructor <;> ring
def kernelDigits(c:Bool)(i:ℕ):ℤ:=
 (Packed.word (if c then Mass954.zT10 else Mass954.zF10) (((((i:ℤ)+504)%1009-504)%1024).toNat)).1
def inputDigits(i:ℕ):ℤ:=if i<504 then gridWord (i+1) else 0
def numProductCheck (c:Bool)(P:ℕ):Prop:=
 P<B104^(2*1009) ∧
 (scan B104 inputDigits 1009).1*(scan B104 (kernelDigits c) 1009).1 =
 (P:ℤ)-(scan B104 (fun _=>(B104/2:ℕ)) (2*1009)).1
instance (c:Bool)(P:ℕ):Decidable (numProductCheck c P):=by unfold numProductCheck;infer_instance
lemma word_bound (v:Array ℕ)(i:ℕ) : |(Packed.word v i).1|≤2^56:=by
 unfold Packed.word
 let u:=v[i/32]! >>> (i%32*114)
 change |(Int.ofNat (u%2^57)-2^56)|≤2^56
 have h:=Nat.mod_lt u (by decide:0<2^57);norm_num at h ⊢;rw[abs_le];omega
lemma kernelCap(c:Bool)(j:Fin 1009):|kernelDigits c j.val|≤2^56 :=word_bound ..
lemma input_eq : inputDigits=Fast.ig:=by funext i;rfl
lemma kernel_eq (c:Bool):kernelDigits c=Fast.kd c:=by funext i;cases c <;>rfl
theorem ok_fast {c:Bool}{P:ℕ}(e:Fast.ok c P):numProductCheck c P:=by
 unfold numProductCheck;rw[input_eq,kernel_eq];exact e
lemma inputCap(j:Fin 1009):|inputDigits j.val|≤2^32 :=by
 by_cases h:j.val<504
 · rw[input_eq];simp only[Fast.ig,if_pos h]
   rw[Int.abs_eq_natAbs]; exact_mod_cast Fast.gsmall ⟨j.val,h⟩
 · simp[inputDigits,h]

theorem digit_product(c:Bool)(P:ℕ)(ok:numProductCheck c P) :
 vec 1009 inputDigits*vec 1009 (kernelDigits c)=vec (2*1009) (signed B104 P):=by
 obtain ⟨fit,h⟩:=ok
 apply equal_by_radix (B104:ℤ) (by decide)
 · rw[eval_mul,eval_vec,eval_vec,evalWord fit]
   rw[(scan_spec ..).1,(scan_spec ..).1,(scan_spec ..).1] at h
   exact h
 · intro k
   have e:=convolution_bound (A:=2^32) (D:=2^56) (n:=1009) (fun i hi=>inputCap ⟨i,hi⟩) (fun i hi=>kernelCap c ⟨i,hi⟩) (by norm_num) k
   have b:|(vec (2*1009) (signed B104 P)).coeff k|≤(B104/2:ℕ):=by
     rw[coeff_vec];split_ifs
     · exact mask_bound (B:=B104) (by decide) (by decide) P k
     · simp[B104]
   have bb:=abs_sub ((vec 1009 inputDigits*vec 1009 (kernelDigits c)).coeff k) ((vec (2*1009) (signed B104 P)).coeff k)
   norm_num[B104] at e b bb ⊢ <;> linarith only[e,b,bb]
def cyclic(P:ℕ)(r:ℤ):ℤ:=
 let k:=(r%1009).toNat
 signed B104 P k+signed B104 P (k+1009)
#print axioms digit_product
end SphericalDesigns.Construction.Latitude.PhysicalMass954

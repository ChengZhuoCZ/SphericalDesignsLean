import SphericalDesigns.Mass954.Packed
import SphericalDesigns.Mass954.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open ExactWordConvolution Polynomial Finset SphericalDesigns.Construction.BoxFFT
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 65536
lemma periodic_rep (k:ℤ):Mass954.rep (((k%1009).toNat:ℤ))=Mass954.rep k:=by
 rw[Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide))];unfold Mass954.rep;congr 1;omega
lemma kernel_direct (c:Bool)(i:ℕ): kernelDigits c i=(Packed.word (Mass954.layers c 10) (Mass954.signedBin (Mass954.rep (i:ℤ))).val).1:=by cases c <;>rfl
theorem fold_physical(c:Bool)(P:ℕ)(ok:numProductCheck c P)(r:ℤ) :
 cyclic P r=∑j:Fin 504,gridWord (j.val+1)*(Packed.word (Mass954.layers c 10) (Mass954.signedBin (Mass954.rep (r-j.val))).val).1 :=by
 let k:ℕ:=(r%1009).toNat
 have hk:k<1009:=by dsimp[k];omega
 have prod:=digit_product c P ok
 have p(i:ℕ)(hi:i<2018): (signed B104 P i)=
   ∑j∈range 1009,inputDigits j*(if j ≤ i ∧ i-j<1009 then kernelDigits c (i-j) else 0):=by
    have h:=congrArg (fun p:Polynomial ℤ=>p.coeff i) prod
    simpa only[product_coeff,coeff_vec,if_pos hi] using h.symm
 unfold cyclic;change signed B104 P k+signed B104 P (k+1009)=_
 rw[p k (by omega),p (k+1009) (by omega),←sum_add_distrib]
 let f(j:ℕ):ℤ:=gridWord (j+1)*(Packed.word (Mass954.layers c 10) (Mass954.signedBin (Mass954.rep (r-(j:ℤ)))).val).1
 have one(j:ℕ)(hj:j<1009):
  inputDigits j*(if j≤k ∧ k-j<1009 then kernelDigits c (k-j) else 0)+
  inputDigits j*(if j≤k+1009 ∧ k+1009-j<1009 then kernelDigits c (k+1009-j) else 0)=
   (if j<504 then f j else 0):=by
   by_cases h:j<504
   · rw[if_pos h];unfold inputDigits;rw[if_pos h];dsimp[f]
     by_cases le:j≤k
     · rw[if_pos ⟨le,by omega⟩,if_neg (by omega)];simp only[mul_zero,add_zero]
       have z:(k-j)=((r-(j:ℤ))%1009).toNat:=by unfold k;omega
       rw[kernel_direct,z,periodic_rep]
     · rw[if_neg (by omega),if_pos ⟨by omega,by omega⟩];simp only[mul_zero,zero_add]
       have z:k+1009-j=((r-(j:ℤ))%1009).toNat:=by unfold k;omega
       rw[kernel_direct,z,periodic_rep]
   · simp[inputDigits,h]
 rw[sum_congr rfl (fun i hi=>one i (mem_range.mp hi))]
 rw[←sum_filter];have s:(range 1009).filter (fun x=>x<504)=range 504:=by ext x;simp;omega
 rw[s,←Fin.sum_univ_eq_sum_range f 504]
#print axioms fold_physical
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954

import SphericalDesigns.Box954.ActualGraph
import SphericalDesigns.Box954.PaperEquationOne
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Finset Complex Real Kernel
noncomputable section
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
def phase0(k:ℤ):ℂ:=exp (I*((k:ℝ)/954:ℝ)*(chartBase 0:ℂ))
lemma char_center{k:ℤ}(band:-953≤k∧k≤953)(j:ZMod 1009):
 chi954 (center954 k) j=chi954 k j:=by
 have eq:= (centered954 band).2.2
 have e:(k:ZMod 1009)=(center954 k:ZMod 1009):=by
  have s:=congrArg (fun x:ℤ=>(x:ZMod 1009)) eq
  simpa [show (1009:ZMod 1009)=0 by decide] using s
 unfold chi954;rw[e]
lemma global_phase(k:ℤ)(j:Fin 504):
 exp (I*((k:ℝ)/954:ℝ)*(chartBase j:ℂ))=
  phase0 k*chi954 k (j.val:ZMod 1009):=by
 have p:=chi_int k (j.val:ℤ)
 simp only[Int.cast_natCast] at p
 rw[p];unfold phase0 chartBase phase freq;rw[←Complex.exp_add]
 congr 1;push_cast;norm_num;ring
lemma raw_read (P:(j:Fin 504)→AtSite j)(n:ℕ)(b:ℤ):
 read954 b (wordZ P n)=∑j:Fin 504,chi954 b (j.val:ZMod 1009)*fullWord P n j:=by
 change (∑j:Fin (504+505),chi954 b j*(if h:j.val<504 then fullWord P n ⟨j.val,h⟩ else 0))=_
 rw[Fin.sum_univ_add]
 have dis(j:Fin 505):¬(Fin.natAdd 504 j).val<504:=by change ¬504+j.val<504;omega
 have off(j:Fin 505):(if h:(Fin.natAdd 504 j).val<504 then fullWord P n ⟨_,h⟩ else 0)=0:=dif_neg (dis j)
 have on(j:Fin 504):(if h:(j.castAdd 505).val<504 then fullWord P n ⟨_,h⟩ else 0)=fullWord P n j:=dif_pos j.isLt
 simp_rw[off,on,mul_zero];rw[sum_const_zero,add_zero]
 apply sum_congr rfl;intro j _
 have e:(j.castAdd 505:ZMod 1009)=(j.val:ZMod 1009):=by
    apply Fin.ext;change j.val=j.val%1009;exact (Nat.mod_eq_of_lt (by omega)).symm
 rw[e]
/-- DFT of each *actual* signed moment word has exactly the phase from the
manuscript's physical positions; not just a symbol on arbitrary sequences. -/
theorem prefixed_read(P:(j:Fin 504)→AtSite j)(n:ℕ){k:ℤ}(band:-953≤k∧k≤953):
 (∑j:Fin 504,exp (I*((k:ℝ)/954:ℝ)*(chartBase j:ℂ))*fullWord P n j)=
   phase0 k*read954 (center954 k) (wordZ P n):=by
 rw[raw_read,Finset.mul_sum];apply sum_congr rfl;intro j _
 rw[global_phase,char_center band];ring
/-- Entire series, summed on the very same motion cloud; excludes the
degree-zero correction only after proving it identically zero. -/
theorem entire_source(q:chartCell)(V:(j:Fin 504)→LocalDirections j){k:ℤ}(band:-953≤k∧k≤953):
 let u:ℝ:=(k:ℝ)/954
 let P: (j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
 HasSum (fun n:ℕ=>(I*(u:ℂ))^(n+1)*(phase0 k*read954 (center954 k) (wordZ P (n+1))))
   ((∑i:CloudVertex,exp (I*(u:ℂ)*((954*Real.arccos ((actualPoint q V i).val 2):ℝ):ℂ)))-
     ∑j:Fin 504,exp (I*(u:ℂ)*(chartBase j:ℂ))*physicalLinear (P j) u):=by
 let u:ℝ:=(k:ℝ)/954
 let P: (j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
 have d:=moved_exponential_decomposition q V u
 have p(n:ℕ):(∑j:Fin 504,exp (I*(u:ℂ)*(chartBase j:ℂ))*((I*(u:ℂ))^n*fullWord P n j))=
    (I*(u:ℂ))^n*(phase0 k*read954 (center954 k) (wordZ P n)):=by
  rw[←prefixed_read P n band,Finset.mul_sum];exact sum_congr rfl (fun _ _=>by ring)
 simp only at d ⊢
 change HasSum (fun n:ℕ=>∑j:Fin 504,exp (I*(u:ℂ)*(chartBase j:ℂ))*((I*(u:ℂ))^n*fullWord P n j)) _ at d
 simp_rw[p] at d
 have z:wordZ P 0=0:=by funext j;unfold wordZ;split_ifs <;>simp[fullWord,degree_zero]
 have v:= (hasSum_nat_add_iff' 1).2 d
 have zr:read954 (center954 k) 0=0:=by simp only[read954,Pi.zero_apply,mul_zero,sum_const_zero]
 simpa only[Finset.sum_range_one,z,zr,mul_zero,sub_zero] using v
#print axioms entire_source
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite

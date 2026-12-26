import SphericalDesigns.Direct954.Deterministic
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Finset Real EndpointMatrix
noncomputable section
set_option maxRecDepth 20000
set_option maxHeartbeats 3000000
def rv(i j:Fin 250):ℤ:=if d i j≤125 then center (125-d i j) (block i) (block j) else 0
def abRow(i:Fin 250):ℤ:=∑j:Fin 250, |rv i j|
def rot(i j:I250):I250:=⟨(i.val%125+j.val%125)%125+(if j.val<125 then 0 else 125),by split <;>omega⟩
lemma rot_inj(i:I250):Function.Injective (rot i):=by
 intro x y h;have e:=Fin.ext_iff.mp h;unfold rot at e;dsimp only at e
 split at e <;> split at e <;> apply Fin.ext <;> omega
def bank0(r:Bool)(j:I250):ℤ:=center (124-j.val%125) r (block j)
theorem tightC(i:Fin 250):100*(abRow i) ≤ 319*(2^48:ℤ):=by
 let e:=Equiv.ofBijective (rot i) ⟨rot_inj i,Finite.surjective_of_injective (rot_inj i)⟩
 have sm:abRow i≤∑j:I250, |bank0 (block i) j|:=calc
  _ ≤ ∑j:I250, |bank0 (block i) (e j)|:=by
   apply sum_le_sum;intro j _;change |rv i j|≤|bank0 (block i) (rot i j)|
   unfold rv;split
   · rename_i h;unfold bank0
     have sh:125-d i j=124-(rot i j).val%125:=by unfold rot d at *;split <;>dsimp only <;>omega
     have bl:block j=block (rot i j):=by unfold block rot;split <;>simp_all <;>omega
     rw[sh,bl]
   · simp only[abs_zero];exact abs_nonneg _
  _ = _:=e.sum_comp (fun j=>|bank0 (block i) j|)
 have two:∀r:Bool,100*(∑j:Fin 250,|bank0 r j|)≤319*(2^48:ℤ):=by decide +kernel
 exact (mul_le_mul_of_nonneg_left sm (by norm_num)).trans (two _)
theorem headRow(i:I250):
 (∑j:I250,|if d i j≤125 then cm (block i) (block j) (-(d i j:ℤ)) else 0|)≤16/5:=by
 have w:=fun j:I250=>matrix_entry all_valid i j
 let u(i j:I250):ℝ:=if d i j≤125 then cm (block i) (block j) (-(d i j:ℤ)) else 0
 have co(j:I250):|u i j-(rv i j:ℝ)/2^48|≤2/2^48:=by
  have h:=w j
  have z:Ttrue i j-realM tint (2^48) i j= -(u i j-(rv i j:ℝ)/2^48):=by
   unfold Ttrue realM tint u rv
   by_cases h:d i j≤125 <;>simp only[h,ite_true,ite_false,Int.cast_sub,Int.cast_pow,Int.cast_ofNat,Int.cast_mul,Int.cast_zero] <;>ring
  rwa[z,abs_neg] at h
 change ∑j,|u i j|≤16/5
 calc
  _ ≤ ∑j:I250,(|(rv i j:ℝ)|/2^48+2/2^48):=by
   apply sum_le_sum;intro j _
   calc
    |u i j|=|(rv i j:ℝ)/2^48+(u i j-(rv i j:ℝ)/2^48)|:=by congr 1;ring
    _ ≤ |(rv i j:ℝ)/2^48|+2/2^48:=(abs_add_le ((rv i j:ℝ)/2^48) (u i j-(rv i j:ℝ)/2^48)).trans (add_le_add_left (co j) _)
    _ = _:=by rw[abs_div,abs_of_pos (by positivity:0<(2:ℝ)^48)]
  _ ≤ _:=by
   rw[sum_add_distrib,←sum_div,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
   have c:=Int.cast_le (R:=ℝ) |>.mpr (tightC i)
   simp only[abRow,Int.cast_mul,Int.cast_sum,Int.cast_abs,Int.cast_pow,Int.cast_ofNat] at c
   norm_num at c ⊢;linarith only[c]
#print axioms headRow
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954

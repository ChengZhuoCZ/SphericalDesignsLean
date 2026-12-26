import SphericalDesigns.EndpointFiniteMatrix
import SphericalDesigns.Direct954.Sound
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Finset Real EndpointMatrix
noncomputable section
abbrev I250:=Fin 250
def block(i:I250):Bool:=decide (i.val<125)
def d(i j:I250):ℕ:=(i.val%125)+(j.val%125)+1
def diag(i j:I250):ℤ:=if i=j then 1 else 0
def tint(i j:I250):ℤ:=diag i j*2^48 -
  (if d i j≤125 then center (125-d i j) (block i) (block j) else 0)
def cm(r c:Bool)(k:ℤ):ℝ:=(Operator.physCoeff (exteriorActual r c (Operator.realRatio 4)) k).re
def Ttrue:Matrix I250 I250 ℝ:=fun i j=>(diag i j:ℝ)-
 (if d i j≤125 then cm (block i) (block j) (-(d i j:ℤ)) else 0)
def realM(A:Matrix I250 I250 ℤ)(b:ℤ):Matrix I250 I250 ℝ:=fun i j=>(A i j:ℝ)/(b:ℝ)
lemma matrix_entry (p:∀n:Fin 250,valid n=true)(i j:I250):
 |Ttrue i j-realM tint (2^48) i j|≤2/2^48:=by
 unfold Ttrue realM tint
 simp only[Int.cast_pow,Int.cast_ofNat,Int.cast_sub,Int.cast_mul,apply_ite (Int.cast : ℤ→ℝ),Int.cast_zero]
 by_cases h:d i j≤125
 · rw[if_pos h,if_pos h]
   let n:Fin 250:=⟨125-d i j,by omega⟩
   have k:(n.val:ℤ)-125= -(d i j:ℤ):=by dsimp[n];omega
   have z:=approximate n (p n) (block i) (block j)
   rw[k] at z
   change |cm (block i) (block j) (-(d i j:ℤ))-(center n (block i) (block j):ℝ)/2^48|≤_ at z
   have e (x y q:ℝ):x-y-(x*2^48-q)/2^48= -(y-q/2^48):=by ring
   rw[e,abs_neg];exact z
 · rw[if_neg h,if_neg h]; simp only[sub_zero,Int.cast_zero]; ring_nf;norm_num
lemma matrix_enclosure(p:∀n:Fin 250,valid n=true):‖op (realM tint (2^48))-op Ttrue‖≤500/2^48:=by
 rw[←op_sub];apply from_rows _ (by norm_num);intro i
 calc
  ∑j:Fin 250,|((realM tint (2^48))-Ttrue) i j| ≤ ∑j:Fin 250,(2/2^48:ℝ) := by
    apply sum_le_sum;intro j _;change |(realM tint _ i j)-Ttrue i j|≤_;rw[abs_sub_comm];exact matrix_entry p i j
  _ =_:=by rw[sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul];norm_num
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954

import SphericalDesigns.LatitudePeriodCharacter
import SphericalDesigns.Mass954.Convolution
import SphericalDesigns.Box954.NonlinearCosineAction
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Finset Real Complex Kernel BoxFFT
noncomputable section
set_option maxHeartbeats 750000
lemma bounded_center{k:ℤ}(band:-953≤k ∧ k≤953):
 (center954 k:ℝ)/1009∈Set.Icc (-(1/2):ℝ) (1/2):=by
 have h:=centered954 band
 have a:(-504:ℝ)≤(center954 k:ℝ):=by exact_mod_cast h.1
 have b:(center954 k:ℝ)≤504:=by exact_mod_cast h.2.1
 constructor <;>linarith
def residualRead(b:ℤ):ℂ:=∑j:Fin 504,chi954 b (j.val:ZMod 1009)*trueVec j
/-- The true 1009-residue K0 kernel as applied to the actual cumulative
mass residual; not the 1024-point numerical DFT used only in estimates. -/
theorem mass_read(s:Bool){k:ℤ}(band:-953≤k ∧ k≤953):
 read954 (center954 k) (fun j=>trueMass s j.val)=
 Operator.blendF (massActual s 4) ((center954 k:ℝ)/1009)*residualRead (center954 k):=by
 let b:=center954 k
 let x:ℝ:=(b:ℝ)/1009
 let f:=massActual s 4
 let c:=Operator.physCoeff f
 have a:Summable (fun l:ℤ=>‖c l‖):=by
  apply Operator.absolute (M:=Operator.tailM 24 (15/2))
  intro l nz
  simpa only[c,f,Operator.physCoeff,Int.cast_neg,abs_neg] using Operator.actual_mass_decay s 4 (neg_ne_zero.mpr nz)
 have u:HasSum (fun l:ℤ=>c l*chi954 b (l:ZMod 1009)) (Operator.blendF f x):=by
  simp_rw[chi_int];exact Operator.symbol_series _ (massCont s 4) a (bounded_center band)
 have row(j:Fin 504):(∑z:ZMod 1009,chi954 b z*Mass954.actualKernel s ((z.val:ℤ)-(j.val:ℤ)))=
     chi954 b (j.val:ZMod 1009)*Operator.blendF f x:=by
  simpa only[Int.cast_natCast] using Operator.translated_character c (chi954 b) a (chi_add b) (j.val:ℤ) _ u
 change (∑z:ZMod 1009,chi954 b z*∑j:Fin 504,Mass954.actualKernel s ((z.val:ℤ)-(j.val:ℤ))*trueVec j)=
    Operator.blendF f x*(∑j:Fin 504,chi954 b (j.val:ZMod 1009)*trueVec j)
 simp_rw[mul_sum];rw[sum_comm]
 apply sum_congr rfl;intro j _
 simp_rw[←mul_assoc,←sum_mul,row];ring
#print axioms mass_read
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954

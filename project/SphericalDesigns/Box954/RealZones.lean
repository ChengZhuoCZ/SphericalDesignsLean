import SphericalDesigns.Box954.Zones
import SphericalDesigns.Direct954.SourceAlgebra
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex Real Kernel.Characteristic.Direct954
noncomputable section
set_option maxHeartbeats 1100000
theorem additive_fold {I:Type*}(l:List I)(u:I→ℤ)(x:ℤ):
 l.foldl (fun a i=>a+u i) x=x+(l.map u).sum:=by
 induction l generalizing x with
 | nil=>simp
 | cons i t ih=>simp only[List.foldl_cons,ih,List.map_cons,List.sum_cons,add_assoc]
def offs(i:Fin 250):ℤ:=(i.val:ℤ)-125
def mag(c n:Nat)(i:Fin 250):ℝ:=|((kfun c n (offs i):Int):ℝ)|
def allowance(c p n:Nat):ℝ:=∑i:Fin 250,if zoneMem (offs i) p then mag c n i else 0
lemma kernel_bin(c p n:Nat):allowance c p n=(zoneWord c p n:ℝ):=by
 let f:Nat→Int:=fun i=>if zoneMem ((i:Int)-125) p then absI (kfun c n ((i:Int)-125)) else 0
 have h:zoneWord c p n=((List.range 250).map f).sum:=by
  unfold zoneWord
  have E : (fun (a:Int)(i:Nat)=>if zoneMem ((i:Int)-125) p then a+absI (kfun c n ((i:Int)-125)) else a)=
     fun a i=>a+f i:=by funext a i;unfold f;split <;>simp_all
  rw[E,additive_fold,zero_add]
 rw[h,finite_sum,Int.cast_sum]
 unfold allowance;apply sum_congr rfl;intro i _
 dsimp[f,mag,offs,absI];split <;>simp_all [Int.cast_natAbs,Int.cast_abs]
theorem split_kernel(c n:Nat)(x:Fin 250→ℂ){B C:ℝ}
 (all:∀i,‖x i‖≤B)(inn:∀i,zoneMem (offs i) 0=true→‖x i‖≤C):
 ‖∑i:Fin 250,(kfun c n (offs i):ℂ)*x i‖≤
      (zoneWord c 0 n:ℝ)*C+(zoneWord c 1 n:ℝ)*B:=by
 rw[←kernel_bin,←kernel_bin];unfold allowance;rw[sum_mul,sum_mul,←sum_add_distrib]
 apply (norm_sum_le ..).trans;apply sum_le_sum;intro i _
 have w:‖(kfun c n (offs i):ℂ)‖=mag c n i:=by rw[←Complex.ofReal_intCast];simp[mag]
 rw[norm_mul,w]
 by_cases s:(offs i).natAbs≤10
 · have a:zoneMem (offs i) 0=true:=by simp[zoneMem,s]
   have b:zoneMem (offs i) 1=false:=by simp[zoneMem,not_lt.mpr s]
   simp only[a,b,if_true,Bool.false_eq_true,if_false,zero_mul,add_zero]
   exact mul_le_mul_of_nonneg_left (inn i a) (abs_nonneg _)
 · have a:zoneMem (offs i) 0=false:=by simp[zoneMem,s]
   have b:zoneMem (offs i) 1=true:=by simp[zoneMem,lt_of_not_ge s]
   simp only[a,b,if_true,Bool.false_eq_true,if_false,zero_mul,zero_add]
   exact mul_le_mul_of_nonneg_left (all i) (abs_nonneg _)
theorem cutoff_source {i:Fin 250}{d:ℤ}(l:58≤d)(h:d≤445)(m:zoneMem (offs i) 0=true):
 48≤d-offs i ∧ d-offs i≤455:=by
 have p:(offs i).natAbs≤10:=by simpa [zoneMem] using m
 have cap:|(offs i)|≤10:=by rw[Int.abs_eq_natAbs];exact_mod_cast p
 have z:=abs_le.mp cap;omega
theorem negative_source {i:Fin 250}{d:ℤ}(dneg:d≤ -1)(physical:0≤d-offs i):
 zoneMem (offs i) 2=true:=by simp[zoneMem];omega
theorem deep_negative_source {i:Fin 250}{d:ℤ}(dneg:d≤ -12)(physical:0≤d-offs i):
 zoneMem (offs i) 3=true:=by simp[zoneMem];omega
/-- One pair of sums for all 388 far sites, not an assumption about
interpolating from finitely many sample targets. -/
theorem far_kernel (c n:Nat)(d:ℤ)(l:58≤d)(h:d≤445)(x:ℤ→ℂ){B C:ℝ}
 (all:∀j,‖x j‖≤B)(inn:∀j,48≤j→j≤455→‖x j‖≤C):
 ‖∑i:Fin 250,(kfun c n (offs i):ℂ)*x (d-offs i)‖≤
      (zoneWord c 0 n:ℝ)*C+(zoneWord c 1 n:ℝ)*B:=
 split_kernel c n _ (fun i=>all _) (fun i hi=>inn _ (cutoff_source l h hi).1 (cutoff_source l h hi).2)
#print axioms far_kernel
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

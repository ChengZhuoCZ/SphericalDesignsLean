import SphericalDesigns.Box954.Merge.W056
import SphericalDesigns.Adjoint954.R056
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T056
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_56(n:Fin 15)(j:ℕ):
 termQ 0 56 (muls[56]!) z56 j n.val =
 (2^20*extterm true n ((56:ℤ)-(j:ℤ))-muR056*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR056.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products56 n
 have mu:muls[56]!=muR056:=by decide +kernel
 rw[mu];exact joint_row_table WR056 true n 56 muR056 z56 j (checkR056 true) p.1 p.2
theorem weight_exact_56:(((List.range 250).map (fun j=>(WR056.w j).natAbs)).sum:Int)=wnum[56]!:=by
 have ew(j:ℕ):WR056.w j=Joint954.dig (if j<125 then x56 else y56) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_56,Int.toNat_of_nonneg (pos_56)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

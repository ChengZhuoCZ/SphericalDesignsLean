import SphericalDesigns.Box954.Merge.W081
import SphericalDesigns.Adjoint954.R081
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T081
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_81(n:Fin 15)(j:ℕ):
 termQ 1 23 (muls[81]!) z81 j n.val =
 (2^20*extterm false n ((23:ℤ)-(j:ℤ))-muR081*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR081.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products81 n
 have mu:muls[81]!=muR081:=by decide +kernel
 rw[mu];exact joint_row_table WR081 false n 23 muR081 z81 j (checkR081 true) p.1 p.2
theorem weight_exact_81:(((List.range 250).map (fun j=>(WR081.w j).natAbs)).sum:Int)=wnum[81]!:=by
 have ew(j:ℕ):WR081.w j=Joint954.dig (if j<125 then x81 else y81) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_81,Int.toNat_of_nonneg (pos_81)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

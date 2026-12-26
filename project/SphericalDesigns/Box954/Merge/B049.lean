import SphericalDesigns.Box954.Merge.W049
import SphericalDesigns.Adjoint954.R049
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T049
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_49(n:Fin 15)(j:ℕ):
 termQ 0 49 (muls[49]!) z49 j n.val =
 (2^20*extterm true n ((49:ℤ)-(j:ℤ))-muR049*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR049.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products49 n
 have mu:muls[49]!=muR049:=by decide +kernel
 rw[mu];exact joint_row_table WR049 true n 49 muR049 z49 j (checkR049 true) p.1 p.2
theorem weight_exact_49:(((List.range 250).map (fun j=>(WR049.w j).natAbs)).sum:Int)=wnum[49]!:=by
 have ew(j:ℕ):WR049.w j=Joint954.dig (if j<125 then x49 else y49) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_49,Int.toNat_of_nonneg (pos_49)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

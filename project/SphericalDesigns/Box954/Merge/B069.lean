import SphericalDesigns.Box954.Merge.W069
import SphericalDesigns.Adjoint954.R069
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T069
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_69(n:Fin 15)(j:ℕ):
 termQ 1 11 (muls[69]!) z69 j n.val =
 (2^20*extterm false n ((11:ℤ)-(j:ℤ))-muR069*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR069.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products69 n
 have mu:muls[69]!=muR069:=by decide +kernel
 rw[mu];exact joint_row_table WR069 false n 11 muR069 z69 j (checkR069 true) p.1 p.2
theorem weight_exact_69:(((List.range 250).map (fun j=>(WR069.w j).natAbs)).sum:Int)=wnum[69]!:=by
 have ew(j:ℕ):WR069.w j=Joint954.dig (if j<125 then x69 else y69) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_69,Int.toNat_of_nonneg (pos_69)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W095
import SphericalDesigns.Adjoint954.R095
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T095
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_95(n:Fin 15)(j:ℕ):
 termQ 1 37 (muls[95]!) z95 j n.val =
 (2^20*extterm false n ((37:ℤ)-(j:ℤ))-muR095*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR095.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products95 n
 have mu:muls[95]!=muR095:=by decide +kernel
 rw[mu];exact joint_row_table WR095 false n 37 muR095 z95 j (checkR095 true) p.1 p.2
theorem weight_exact_95:(((List.range 250).map (fun j=>(WR095.w j).natAbs)).sum:Int)=wnum[95]!:=by
 have ew(j:ℕ):WR095.w j=Joint954.dig (if j<125 then x95 else y95) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_95,Int.toNat_of_nonneg (pos_95)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W030
import SphericalDesigns.Adjoint954.R030
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T030
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_30(n:Fin 15)(j:ℕ):
 termQ 0 30 (muls[30]!) z30 j n.val =
 (2^20*extterm true n ((30:ℤ)-(j:ℤ))-muR030*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR030.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products30 n
 have mu:muls[30]!=muR030:=by decide +kernel
 rw[mu];exact joint_row_table WR030 true n 30 muR030 z30 j (checkR030 true) p.1 p.2
theorem weight_exact_30:(((List.range 250).map (fun j=>(WR030.w j).natAbs)).sum:Int)=wnum[30]!:=by
 have ew(j:ℕ):WR030.w j=Joint954.dig (if j<125 then x30 else y30) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_30,Int.toNat_of_nonneg (pos_30)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

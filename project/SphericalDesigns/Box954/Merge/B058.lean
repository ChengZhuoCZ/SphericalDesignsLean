import SphericalDesigns.Box954.Merge.W058
import SphericalDesigns.Adjoint954.R058
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T058
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_58(n:Fin 15)(j:ℕ):
 termQ 1 0 (muls[58]!) z58 j n.val =
 (2^20*extterm false n ((0:ℤ)-(j:ℤ))-muR058*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR058.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products58 n
 have mu:muls[58]!=muR058:=by decide +kernel
 rw[mu];exact joint_row_table WR058 false n 0 muR058 z58 j (checkR058 true) p.1 p.2
theorem weight_exact_58:(((List.range 250).map (fun j=>(WR058.w j).natAbs)).sum:Int)=wnum[58]!:=by
 have ew(j:ℕ):WR058.w j=Joint954.dig (if j<125 then x58 else y58) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_58,Int.toNat_of_nonneg (pos_58)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

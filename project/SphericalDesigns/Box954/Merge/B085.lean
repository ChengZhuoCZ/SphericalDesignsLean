import SphericalDesigns.Box954.Merge.W085
import SphericalDesigns.Adjoint954.R085
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T085
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_85(n:Fin 15)(j:ℕ):
 termQ 1 27 (muls[85]!) z85 j n.val =
 (2^20*extterm false n ((27:ℤ)-(j:ℤ))-muR085*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR085.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products85 n
 have mu:muls[85]!=muR085:=by decide +kernel
 rw[mu];exact joint_row_table WR085 false n 27 muR085 z85 j (checkR085 true) p.1 p.2
theorem weight_exact_85:(((List.range 250).map (fun j=>(WR085.w j).natAbs)).sum:Int)=wnum[85]!:=by
 have ew(j:ℕ):WR085.w j=Joint954.dig (if j<125 then x85 else y85) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_85,Int.toNat_of_nonneg (pos_85)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

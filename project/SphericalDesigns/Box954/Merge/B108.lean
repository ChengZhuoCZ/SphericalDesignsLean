import SphericalDesigns.Box954.Merge.W108
import SphericalDesigns.Adjoint954.R108
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T108
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_108(n:Fin 15)(j:ℕ):
 termQ 1 50 (muls[108]!) z108 j n.val =
 (2^20*extterm false n ((50:ℤ)-(j:ℤ))-muR108*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR108.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products108 n
 have mu:muls[108]!=muR108:=by decide +kernel
 rw[mu];exact joint_row_table WR108 false n 50 muR108 z108 j (checkR108 true) p.1 p.2
theorem weight_exact_108:(((List.range 250).map (fun j=>(WR108.w j).natAbs)).sum:Int)=wnum[108]!:=by
 have ew(j:ℕ):WR108.w j=Joint954.dig (if j<125 then x108 else y108) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_108,Int.toNat_of_nonneg (pos_108)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

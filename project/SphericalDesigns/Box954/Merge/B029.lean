import SphericalDesigns.Box954.Merge.W029
import SphericalDesigns.Adjoint954.R029
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T029
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_29(n:Fin 15)(j:ℕ):
 termQ 0 29 (muls[29]!) z29 j n.val =
 (2^20*extterm true n ((29:ℤ)-(j:ℤ))-muR029*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR029.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products29 n
 have mu:muls[29]!=muR029:=by decide +kernel
 rw[mu];exact joint_row_table WR029 true n 29 muR029 z29 j (checkR029 true) p.1 p.2
theorem weight_exact_29:(((List.range 250).map (fun j=>(WR029.w j).natAbs)).sum:Int)=wnum[29]!:=by
 have ew(j:ℕ):WR029.w j=Joint954.dig (if j<125 then x29 else y29) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_29,Int.toNat_of_nonneg (pos_29)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

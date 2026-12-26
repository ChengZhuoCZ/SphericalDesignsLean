import SphericalDesigns.Box954.Merge.W041
import SphericalDesigns.Adjoint954.R041
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T041
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_41(n:Fin 15)(j:ℕ):
 termQ 0 41 (muls[41]!) z41 j n.val =
 (2^20*extterm true n ((41:ℤ)-(j:ℤ))-muR041*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR041.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products41 n
 have mu:muls[41]!=muR041:=by decide +kernel
 rw[mu];exact joint_row_table WR041 true n 41 muR041 z41 j (checkR041 true) p.1 p.2
theorem weight_exact_41:(((List.range 250).map (fun j=>(WR041.w j).natAbs)).sum:Int)=wnum[41]!:=by
 have ew(j:ℕ):WR041.w j=Joint954.dig (if j<125 then x41 else y41) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_41,Int.toNat_of_nonneg (pos_41)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

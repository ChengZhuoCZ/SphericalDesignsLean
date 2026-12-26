import SphericalDesigns.Box954.Merge.W007
import SphericalDesigns.Adjoint954.R007
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T007
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_7(n:Fin 15)(j:ℕ):
 termQ 0 7 (muls[7]!) z7 j n.val =
 (2^20*extterm true n ((7:ℤ)-(j:ℤ))-muR007*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR007.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products7 n
 have mu:muls[7]!=muR007:=by decide +kernel
 rw[mu];exact joint_row_table WR007 true n 7 muR007 z7 j (checkR007 true) p.1 p.2
theorem weight_exact_7:(((List.range 250).map (fun j=>(WR007.w j).natAbs)).sum:Int)=wnum[7]!:=by
 have ew(j:ℕ):WR007.w j=Joint954.dig (if j<125 then x7 else y7) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_7,Int.toNat_of_nonneg (pos_7)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

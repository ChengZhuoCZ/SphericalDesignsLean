import SphericalDesigns.Box954.Merge.W103
import SphericalDesigns.Adjoint954.R103
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T103
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_103(n:Fin 15)(j:ℕ):
 termQ 1 45 (muls[103]!) z103 j n.val =
 (2^20*extterm false n ((45:ℤ)-(j:ℤ))-muR103*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR103.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products103 n
 have mu:muls[103]!=muR103:=by decide +kernel
 rw[mu];exact joint_row_table WR103 false n 45 muR103 z103 j (checkR103 true) p.1 p.2
theorem weight_exact_103:(((List.range 250).map (fun j=>(WR103.w j).natAbs)).sum:Int)=wnum[103]!:=by
 have ew(j:ℕ):WR103.w j=Joint954.dig (if j<125 then x103 else y103) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_103,Int.toNat_of_nonneg (pos_103)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

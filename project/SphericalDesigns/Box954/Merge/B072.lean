import SphericalDesigns.Box954.Merge.W072
import SphericalDesigns.Adjoint954.R072
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T072
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_72(n:Fin 15)(j:ℕ):
 termQ 1 14 (muls[72]!) z72 j n.val =
 (2^20*extterm false n ((14:ℤ)-(j:ℤ))-muR072*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR072.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products72 n
 have mu:muls[72]!=muR072:=by decide +kernel
 rw[mu];exact joint_row_table WR072 false n 14 muR072 z72 j (checkR072 true) p.1 p.2
theorem weight_exact_72:(((List.range 250).map (fun j=>(WR072.w j).natAbs)).sum:Int)=wnum[72]!:=by
 have ew(j:ℕ):WR072.w j=Joint954.dig (if j<125 then x72 else y72) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_72,Int.toNat_of_nonneg (pos_72)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W096
import SphericalDesigns.Adjoint954.R096
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T096
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_96(n:Fin 15)(j:ℕ):
 termQ 1 38 (muls[96]!) z96 j n.val =
 (2^20*extterm false n ((38:ℤ)-(j:ℤ))-muR096*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR096.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products96 n
 have mu:muls[96]!=muR096:=by decide +kernel
 rw[mu];exact joint_row_table WR096 false n 38 muR096 z96 j (checkR096 true) p.1 p.2
theorem weight_exact_96:(((List.range 250).map (fun j=>(WR096.w j).natAbs)).sum:Int)=wnum[96]!:=by
 have ew(j:ℕ):WR096.w j=Joint954.dig (if j<125 then x96 else y96) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_96,Int.toNat_of_nonneg (pos_96)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

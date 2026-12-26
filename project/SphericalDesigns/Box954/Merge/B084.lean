import SphericalDesigns.Box954.Merge.W084
import SphericalDesigns.Adjoint954.R084
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T084
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_84(n:Fin 15)(j:ℕ):
 termQ 1 26 (muls[84]!) z84 j n.val =
 (2^20*extterm false n ((26:ℤ)-(j:ℤ))-muR084*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR084.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products84 n
 have mu:muls[84]!=muR084:=by decide +kernel
 rw[mu];exact joint_row_table WR084 false n 26 muR084 z84 j (checkR084 true) p.1 p.2
theorem weight_exact_84:(((List.range 250).map (fun j=>(WR084.w j).natAbs)).sum:Int)=wnum[84]!:=by
 have ew(j:ℕ):WR084.w j=Joint954.dig (if j<125 then x84 else y84) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_84,Int.toNat_of_nonneg (pos_84)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

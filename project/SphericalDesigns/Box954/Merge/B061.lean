import SphericalDesigns.Box954.Merge.W061
import SphericalDesigns.Adjoint954.R061
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T061
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_61(n:Fin 15)(j:ℕ):
 termQ 1 3 (muls[61]!) z61 j n.val =
 (2^20*extterm false n ((3:ℤ)-(j:ℤ))-muR061*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR061.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products61 n
 have mu:muls[61]!=muR061:=by decide +kernel
 rw[mu];exact joint_row_table WR061 false n 3 muR061 z61 j (checkR061 true) p.1 p.2
theorem weight_exact_61:(((List.range 250).map (fun j=>(WR061.w j).natAbs)).sum:Int)=wnum[61]!:=by
 have ew(j:ℕ):WR061.w j=Joint954.dig (if j<125 then x61 else y61) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_61,Int.toNat_of_nonneg (pos_61)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W031
import SphericalDesigns.Adjoint954.R031
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T031
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_31(n:Fin 15)(j:ℕ):
 termQ 0 31 (muls[31]!) z31 j n.val =
 (2^20*extterm true n ((31:ℤ)-(j:ℤ))-muR031*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR031.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products31 n
 have mu:muls[31]!=muR031:=by decide +kernel
 rw[mu];exact joint_row_table WR031 true n 31 muR031 z31 j (checkR031 true) p.1 p.2
theorem weight_exact_31:(((List.range 250).map (fun j=>(WR031.w j).natAbs)).sum:Int)=wnum[31]!:=by
 have ew(j:ℕ):WR031.w j=Joint954.dig (if j<125 then x31 else y31) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_31,Int.toNat_of_nonneg (pos_31)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W099
import SphericalDesigns.Adjoint954.R099
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T099
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_99(n:Fin 15)(j:ℕ):
 termQ 1 41 (muls[99]!) z99 j n.val =
 (2^20*extterm false n ((41:ℤ)-(j:ℤ))-muR099*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR099.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products99 n
 have mu:muls[99]!=muR099:=by decide +kernel
 rw[mu];exact joint_row_table WR099 false n 41 muR099 z99 j (checkR099 true) p.1 p.2
theorem weight_exact_99:(((List.range 250).map (fun j=>(WR099.w j).natAbs)).sum:Int)=wnum[99]!:=by
 have ew(j:ℕ):WR099.w j=Joint954.dig (if j<125 then x99 else y99) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_99,Int.toNat_of_nonneg (pos_99)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W113
import SphericalDesigns.Adjoint954.R113
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T113
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_113(n:Fin 15)(j:ℕ):
 termQ 1 55 (muls[113]!) z113 j n.val =
 (2^20*extterm false n ((55:ℤ)-(j:ℤ))-muR113*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR113.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products113 n
 have mu:muls[113]!=muR113:=by decide +kernel
 rw[mu];exact joint_row_table WR113 false n 55 muR113 z113 j (checkR113 true) p.1 p.2
theorem weight_exact_113:(((List.range 250).map (fun j=>(WR113.w j).natAbs)).sum:Int)=wnum[113]!:=by
 have ew(j:ℕ):WR113.w j=Joint954.dig (if j<125 then x113 else y113) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_113,Int.toNat_of_nonneg (pos_113)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

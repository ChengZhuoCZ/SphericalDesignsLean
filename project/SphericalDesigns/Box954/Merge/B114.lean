import SphericalDesigns.Box954.Merge.W114
import SphericalDesigns.Adjoint954.R114
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T114
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_114(n:Fin 15)(j:ℕ):
 termQ 1 56 (muls[114]!) z114 j n.val =
 (2^20*extterm false n ((56:ℤ)-(j:ℤ))-muR114*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR114.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products114 n
 have mu:muls[114]!=muR114:=by decide +kernel
 rw[mu];exact joint_row_table WR114 false n 56 muR114 z114 j (checkR114 true) p.1 p.2
theorem weight_exact_114:(((List.range 250).map (fun j=>(WR114.w j).natAbs)).sum:Int)=wnum[114]!:=by
 have ew(j:ℕ):WR114.w j=Joint954.dig (if j<125 then x114 else y114) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_114,Int.toNat_of_nonneg (pos_114)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W019
import SphericalDesigns.Adjoint954.R019
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T019
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_19(n:Fin 15)(j:ℕ):
 termQ 0 19 (muls[19]!) z19 j n.val =
 (2^20*extterm true n ((19:ℤ)-(j:ℤ))-muR019*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR019.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products19 n
 have mu:muls[19]!=muR019:=by decide +kernel
 rw[mu];exact joint_row_table WR019 true n 19 muR019 z19 j (checkR019 true) p.1 p.2
theorem weight_exact_19:(((List.range 250).map (fun j=>(WR019.w j).natAbs)).sum:Int)=wnum[19]!:=by
 have ew(j:ℕ):WR019.w j=Joint954.dig (if j<125 then x19 else y19) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_19,Int.toNat_of_nonneg (pos_19)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

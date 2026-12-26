import SphericalDesigns.Box954.Merge.W002
import SphericalDesigns.Adjoint954.R002
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T002
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_2(n:Fin 15)(j:ℕ):
 termQ 0 2 (muls[2]!) z2 j n.val =
 (2^20*extterm true n ((2:ℤ)-(j:ℤ))-muR002*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR002.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products2 n
 have mu:muls[2]!=muR002:=by decide +kernel
 rw[mu];exact joint_row_table WR002 true n 2 muR002 z2 j (checkR002 true) p.1 p.2
theorem weight_exact_2:(((List.range 250).map (fun j=>(WR002.w j).natAbs)).sum:Int)=wnum[2]!:=by
 have ew(j:ℕ):WR002.w j=Joint954.dig (if j<125 then x2 else y2) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_2,Int.toNat_of_nonneg (pos_2)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

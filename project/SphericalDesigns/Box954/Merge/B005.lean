import SphericalDesigns.Box954.Merge.W005
import SphericalDesigns.Adjoint954.R005
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T005
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_5(n:Fin 15)(j:ℕ):
 termQ 0 5 (muls[5]!) z5 j n.val =
 (2^20*extterm true n ((5:ℤ)-(j:ℤ))-muR005*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR005.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products5 n
 have mu:muls[5]!=muR005:=by decide +kernel
 rw[mu];exact joint_row_table WR005 true n 5 muR005 z5 j (checkR005 true) p.1 p.2
theorem weight_exact_5:(((List.range 250).map (fun j=>(WR005.w j).natAbs)).sum:Int)=wnum[5]!:=by
 have ew(j:ℕ):WR005.w j=Joint954.dig (if j<125 then x5 else y5) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_5,Int.toNat_of_nonneg (pos_5)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

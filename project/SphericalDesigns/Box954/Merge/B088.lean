import SphericalDesigns.Box954.Merge.W088
import SphericalDesigns.Adjoint954.R088
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T088
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_88(n:Fin 15)(j:ℕ):
 termQ 1 30 (muls[88]!) z88 j n.val =
 (2^20*extterm false n ((30:ℤ)-(j:ℤ))-muR088*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR088.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products88 n
 have mu:muls[88]!=muR088:=by decide +kernel
 rw[mu];exact joint_row_table WR088 false n 30 muR088 z88 j (checkR088 true) p.1 p.2
theorem weight_exact_88:(((List.range 250).map (fun j=>(WR088.w j).natAbs)).sum:Int)=wnum[88]!:=by
 have ew(j:ℕ):WR088.w j=Joint954.dig (if j<125 then x88 else y88) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_88,Int.toNat_of_nonneg (pos_88)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

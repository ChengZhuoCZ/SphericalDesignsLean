import SphericalDesigns.Box954.Merge.W036
import SphericalDesigns.Adjoint954.R036
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T036
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_36(n:Fin 15)(j:ℕ):
 termQ 0 36 (muls[36]!) z36 j n.val =
 (2^20*extterm true n ((36:ℤ)-(j:ℤ))-muR036*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR036.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products36 n
 have mu:muls[36]!=muR036:=by decide +kernel
 rw[mu];exact joint_row_table WR036 true n 36 muR036 z36 j (checkR036 true) p.1 p.2
theorem weight_exact_36:(((List.range 250).map (fun j=>(WR036.w j).natAbs)).sum:Int)=wnum[36]!:=by
 have ew(j:ℕ):WR036.w j=Joint954.dig (if j<125 then x36 else y36) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_36,Int.toNat_of_nonneg (pos_36)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

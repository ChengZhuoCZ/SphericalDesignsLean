import SphericalDesigns.Box954.Merge.W067
import SphericalDesigns.Adjoint954.R067
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T067
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_67(n:Fin 15)(j:ℕ):
 termQ 1 9 (muls[67]!) z67 j n.val =
 (2^20*extterm false n ((9:ℤ)-(j:ℤ))-muR067*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR067.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products67 n
 have mu:muls[67]!=muR067:=by decide +kernel
 rw[mu];exact joint_row_table WR067 false n 9 muR067 z67 j (checkR067 true) p.1 p.2
theorem weight_exact_67:(((List.range 250).map (fun j=>(WR067.w j).natAbs)).sum:Int)=wnum[67]!:=by
 have ew(j:ℕ):WR067.w j=Joint954.dig (if j<125 then x67 else y67) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_67,Int.toNat_of_nonneg (pos_67)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

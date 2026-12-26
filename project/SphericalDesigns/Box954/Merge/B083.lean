import SphericalDesigns.Box954.Merge.W083
import SphericalDesigns.Adjoint954.R083
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T083
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_83(n:Fin 15)(j:ℕ):
 termQ 1 25 (muls[83]!) z83 j n.val =
 (2^20*extterm false n ((25:ℤ)-(j:ℤ))-muR083*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR083.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products83 n
 have mu:muls[83]!=muR083:=by decide +kernel
 rw[mu];exact joint_row_table WR083 false n 25 muR083 z83 j (checkR083 true) p.1 p.2
theorem weight_exact_83:(((List.range 250).map (fun j=>(WR083.w j).natAbs)).sum:Int)=wnum[83]!:=by
 have ew(j:ℕ):WR083.w j=Joint954.dig (if j<125 then x83 else y83) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_83,Int.toNat_of_nonneg (pos_83)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

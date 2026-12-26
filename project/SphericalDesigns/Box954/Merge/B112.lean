import SphericalDesigns.Box954.Merge.W112
import SphericalDesigns.Adjoint954.R112
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T112
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_112(n:Fin 15)(j:ℕ):
 termQ 1 54 (muls[112]!) z112 j n.val =
 (2^20*extterm false n ((54:ℤ)-(j:ℤ))-muR112*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR112.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products112 n
 have mu:muls[112]!=muR112:=by decide +kernel
 rw[mu];exact joint_row_table WR112 false n 54 muR112 z112 j (checkR112 true) p.1 p.2
theorem weight_exact_112:(((List.range 250).map (fun j=>(WR112.w j).natAbs)).sum:Int)=wnum[112]!:=by
 have ew(j:ℕ):WR112.w j=Joint954.dig (if j<125 then x112 else y112) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_112,Int.toNat_of_nonneg (pos_112)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

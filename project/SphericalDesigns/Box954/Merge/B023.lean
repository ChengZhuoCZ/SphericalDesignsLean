import SphericalDesigns.Box954.Merge.W023
import SphericalDesigns.Adjoint954.R023
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T023
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_23(n:Fin 15)(j:ℕ):
 termQ 0 23 (muls[23]!) z23 j n.val =
 (2^20*extterm true n ((23:ℤ)-(j:ℤ))-muR023*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR023.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products23 n
 have mu:muls[23]!=muR023:=by decide +kernel
 rw[mu];exact joint_row_table WR023 true n 23 muR023 z23 j (checkR023 true) p.1 p.2
theorem weight_exact_23:(((List.range 250).map (fun j=>(WR023.w j).natAbs)).sum:Int)=wnum[23]!:=by
 have ew(j:ℕ):WR023.w j=Joint954.dig (if j<125 then x23 else y23) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_23,Int.toNat_of_nonneg (pos_23)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

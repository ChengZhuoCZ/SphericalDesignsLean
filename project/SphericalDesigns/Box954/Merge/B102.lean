import SphericalDesigns.Box954.Merge.W102
import SphericalDesigns.Adjoint954.R102
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T102
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_102(n:Fin 15)(j:ℕ):
 termQ 1 44 (muls[102]!) z102 j n.val =
 (2^20*extterm false n ((44:ℤ)-(j:ℤ))-muR102*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR102.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products102 n
 have mu:muls[102]!=muR102:=by decide +kernel
 rw[mu];exact joint_row_table WR102 false n 44 muR102 z102 j (checkR102 true) p.1 p.2
theorem weight_exact_102:(((List.range 250).map (fun j=>(WR102.w j).natAbs)).sum:Int)=wnum[102]!:=by
 have ew(j:ℕ):WR102.w j=Joint954.dig (if j<125 then x102 else y102) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_102,Int.toNat_of_nonneg (pos_102)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

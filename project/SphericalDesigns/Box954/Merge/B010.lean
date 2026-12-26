import SphericalDesigns.Box954.Merge.W010
import SphericalDesigns.Adjoint954.R010
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T010
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_10(n:Fin 15)(j:ℕ):
 termQ 0 10 (muls[10]!) z10 j n.val =
 (2^20*extterm true n ((10:ℤ)-(j:ℤ))-muR010*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR010.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products10 n
 have mu:muls[10]!=muR010:=by decide +kernel
 rw[mu];exact joint_row_table WR010 true n 10 muR010 z10 j (checkR010 true) p.1 p.2
theorem weight_exact_10:(((List.range 250).map (fun j=>(WR010.w j).natAbs)).sum:Int)=wnum[10]!:=by
 have ew(j:ℕ):WR010.w j=Joint954.dig (if j<125 then x10 else y10) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_10,Int.toNat_of_nonneg (pos_10)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

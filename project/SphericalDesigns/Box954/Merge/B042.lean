import SphericalDesigns.Box954.Merge.W042
import SphericalDesigns.Adjoint954.R042
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T042
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_42(n:Fin 15)(j:ℕ):
 termQ 0 42 (muls[42]!) z42 j n.val =
 (2^20*extterm true n ((42:ℤ)-(j:ℤ))-muR042*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR042.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products42 n
 have mu:muls[42]!=muR042:=by decide +kernel
 rw[mu];exact joint_row_table WR042 true n 42 muR042 z42 j (checkR042 true) p.1 p.2
theorem weight_exact_42:(((List.range 250).map (fun j=>(WR042.w j).natAbs)).sum:Int)=wnum[42]!:=by
 have ew(j:ℕ):WR042.w j=Joint954.dig (if j<125 then x42 else y42) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_42,Int.toNat_of_nonneg (pos_42)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W032
import SphericalDesigns.Adjoint954.R032
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T032
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_32(n:Fin 15)(j:ℕ):
 termQ 0 32 (muls[32]!) z32 j n.val =
 (2^20*extterm true n ((32:ℤ)-(j:ℤ))-muR032*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR032.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products32 n
 have mu:muls[32]!=muR032:=by decide +kernel
 rw[mu];exact joint_row_table WR032 true n 32 muR032 z32 j (checkR032 true) p.1 p.2
theorem weight_exact_32:(((List.range 250).map (fun j=>(WR032.w j).natAbs)).sum:Int)=wnum[32]!:=by
 have ew(j:ℕ):WR032.w j=Joint954.dig (if j<125 then x32 else y32) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_32,Int.toNat_of_nonneg (pos_32)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

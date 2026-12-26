import SphericalDesigns.Box954.Merge.W064
import SphericalDesigns.Adjoint954.R064
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T064
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_64(n:Fin 15)(j:ℕ):
 termQ 1 6 (muls[64]!) z64 j n.val =
 (2^20*extterm false n ((6:ℤ)-(j:ℤ))-muR064*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR064.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products64 n
 have mu:muls[64]!=muR064:=by decide +kernel
 rw[mu];exact joint_row_table WR064 false n 6 muR064 z64 j (checkR064 true) p.1 p.2
theorem weight_exact_64:(((List.range 250).map (fun j=>(WR064.w j).natAbs)).sum:Int)=wnum[64]!:=by
 have ew(j:ℕ):WR064.w j=Joint954.dig (if j<125 then x64 else y64) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_64,Int.toNat_of_nonneg (pos_64)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

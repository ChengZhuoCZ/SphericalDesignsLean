import SphericalDesigns.Box954.Merge.W008
import SphericalDesigns.Adjoint954.R008
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T008
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_8(n:Fin 15)(j:ℕ):
 termQ 0 8 (muls[8]!) z8 j n.val =
 (2^20*extterm true n ((8:ℤ)-(j:ℤ))-muR008*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR008.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products8 n
 have mu:muls[8]!=muR008:=by decide +kernel
 rw[mu];exact joint_row_table WR008 true n 8 muR008 z8 j (checkR008 true) p.1 p.2
theorem weight_exact_8:(((List.range 250).map (fun j=>(WR008.w j).natAbs)).sum:Int)=wnum[8]!:=by
 have ew(j:ℕ):WR008.w j=Joint954.dig (if j<125 then x8 else y8) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_8,Int.toNat_of_nonneg (pos_8)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

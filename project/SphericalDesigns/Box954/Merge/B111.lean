import SphericalDesigns.Box954.Merge.W111
import SphericalDesigns.Adjoint954.R111
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T111
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_111(n:Fin 15)(j:ℕ):
 termQ 1 53 (muls[111]!) z111 j n.val =
 (2^20*extterm false n ((53:ℤ)-(j:ℤ))-muR111*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR111.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products111 n
 have mu:muls[111]!=muR111:=by decide +kernel
 rw[mu];exact joint_row_table WR111 false n 53 muR111 z111 j (checkR111 true) p.1 p.2
theorem weight_exact_111:(((List.range 250).map (fun j=>(WR111.w j).natAbs)).sum:Int)=wnum[111]!:=by
 have ew(j:ℕ):WR111.w j=Joint954.dig (if j<125 then x111 else y111) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_111,Int.toNat_of_nonneg (pos_111)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

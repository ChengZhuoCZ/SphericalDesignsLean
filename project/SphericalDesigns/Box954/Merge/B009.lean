import SphericalDesigns.Box954.Merge.W009
import SphericalDesigns.Adjoint954.R009
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T009
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_9(n:Fin 15)(j:ℕ):
 termQ 0 9 (muls[9]!) z9 j n.val =
 (2^20*extterm true n ((9:ℤ)-(j:ℤ))-muR009*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR009.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products9 n
 have mu:muls[9]!=muR009:=by decide +kernel
 rw[mu];exact joint_row_table WR009 true n 9 muR009 z9 j (checkR009 true) p.1 p.2
theorem weight_exact_9:(((List.range 250).map (fun j=>(WR009.w j).natAbs)).sum:Int)=wnum[9]!:=by
 have ew(j:ℕ):WR009.w j=Joint954.dig (if j<125 then x9 else y9) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_9,Int.toNat_of_nonneg (pos_9)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

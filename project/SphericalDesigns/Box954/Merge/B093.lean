import SphericalDesigns.Box954.Merge.W093
import SphericalDesigns.Adjoint954.R093
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T093
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_93(n:Fin 15)(j:ℕ):
 termQ 1 35 (muls[93]!) z93 j n.val =
 (2^20*extterm false n ((35:ℤ)-(j:ℤ))-muR093*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR093.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products93 n
 have mu:muls[93]!=muR093:=by decide +kernel
 rw[mu];exact joint_row_table WR093 false n 35 muR093 z93 j (checkR093 true) p.1 p.2
theorem weight_exact_93:(((List.range 250).map (fun j=>(WR093.w j).natAbs)).sum:Int)=wnum[93]!:=by
 have ew(j:ℕ):WR093.w j=Joint954.dig (if j<125 then x93 else y93) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_93,Int.toNat_of_nonneg (pos_93)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

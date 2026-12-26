import SphericalDesigns.Box954.Merge.W073
import SphericalDesigns.Adjoint954.R073
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T073
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_73(n:Fin 15)(j:ℕ):
 termQ 1 15 (muls[73]!) z73 j n.val =
 (2^20*extterm false n ((15:ℤ)-(j:ℤ))-muR073*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR073.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products73 n
 have mu:muls[73]!=muR073:=by decide +kernel
 rw[mu];exact joint_row_table WR073 false n 15 muR073 z73 j (checkR073 true) p.1 p.2
theorem weight_exact_73:(((List.range 250).map (fun j=>(WR073.w j).natAbs)).sum:Int)=wnum[73]!:=by
 have ew(j:ℕ):WR073.w j=Joint954.dig (if j<125 then x73 else y73) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_73,Int.toNat_of_nonneg (pos_73)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

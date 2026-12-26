import SphericalDesigns.Box954.Merge.W098
import SphericalDesigns.Adjoint954.R098
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T098
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_98(n:Fin 15)(j:ℕ):
 termQ 1 40 (muls[98]!) z98 j n.val =
 (2^20*extterm false n ((40:ℤ)-(j:ℤ))-muR098*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR098.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products98 n
 have mu:muls[98]!=muR098:=by decide +kernel
 rw[mu];exact joint_row_table WR098 false n 40 muR098 z98 j (checkR098 true) p.1 p.2
theorem weight_exact_98:(((List.range 250).map (fun j=>(WR098.w j).natAbs)).sum:Int)=wnum[98]!:=by
 have ew(j:ℕ):WR098.w j=Joint954.dig (if j<125 then x98 else y98) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_98,Int.toNat_of_nonneg (pos_98)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

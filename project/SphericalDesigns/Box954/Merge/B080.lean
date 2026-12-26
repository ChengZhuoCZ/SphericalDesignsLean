import SphericalDesigns.Box954.Merge.W080
import SphericalDesigns.Adjoint954.R080
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T080
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_80(n:Fin 15)(j:ℕ):
 termQ 1 22 (muls[80]!) z80 j n.val =
 (2^20*extterm false n ((22:ℤ)-(j:ℤ))-muR080*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR080.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products80 n
 have mu:muls[80]!=muR080:=by decide +kernel
 rw[mu];exact joint_row_table WR080 false n 22 muR080 z80 j (checkR080 true) p.1 p.2
theorem weight_exact_80:(((List.range 250).map (fun j=>(WR080.w j).natAbs)).sum:Int)=wnum[80]!:=by
 have ew(j:ℕ):WR080.w j=Joint954.dig (if j<125 then x80 else y80) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_80,Int.toNat_of_nonneg (pos_80)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

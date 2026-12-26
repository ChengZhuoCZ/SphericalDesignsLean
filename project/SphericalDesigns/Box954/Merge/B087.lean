import SphericalDesigns.Box954.Merge.W087
import SphericalDesigns.Adjoint954.R087
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T087
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_87(n:Fin 15)(j:ℕ):
 termQ 1 29 (muls[87]!) z87 j n.val =
 (2^20*extterm false n ((29:ℤ)-(j:ℤ))-muR087*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR087.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products87 n
 have mu:muls[87]!=muR087:=by decide +kernel
 rw[mu];exact joint_row_table WR087 false n 29 muR087 z87 j (checkR087 true) p.1 p.2
theorem weight_exact_87:(((List.range 250).map (fun j=>(WR087.w j).natAbs)).sum:Int)=wnum[87]!:=by
 have ew(j:ℕ):WR087.w j=Joint954.dig (if j<125 then x87 else y87) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_87,Int.toNat_of_nonneg (pos_87)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

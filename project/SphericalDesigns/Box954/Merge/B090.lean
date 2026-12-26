import SphericalDesigns.Box954.Merge.W090
import SphericalDesigns.Adjoint954.R090
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T090
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_90(n:Fin 15)(j:ℕ):
 termQ 1 32 (muls[90]!) z90 j n.val =
 (2^20*extterm false n ((32:ℤ)-(j:ℤ))-muR090*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR090.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products90 n
 have mu:muls[90]!=muR090:=by decide +kernel
 rw[mu];exact joint_row_table WR090 false n 32 muR090 z90 j (checkR090 true) p.1 p.2
theorem weight_exact_90:(((List.range 250).map (fun j=>(WR090.w j).natAbs)).sum:Int)=wnum[90]!:=by
 have ew(j:ℕ):WR090.w j=Joint954.dig (if j<125 then x90 else y90) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_90,Int.toNat_of_nonneg (pos_90)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W001
import SphericalDesigns.Adjoint954.R001
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T001
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_1(n:Fin 15)(j:ℕ):
 termQ 0 1 (muls[1]!) z1 j n.val =
 (2^20*extterm true n ((1:ℤ)-(j:ℤ))-muR001*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR001.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products1 n
 have mu:muls[1]!=muR001:=by decide +kernel
 rw[mu];exact joint_row_table WR001 true n 1 muR001 z1 j (checkR001 true) p.1 p.2
theorem weight_exact_1:(((List.range 250).map (fun j=>(WR001.w j).natAbs)).sum:Int)=wnum[1]!:=by
 have ew(j:ℕ):WR001.w j=Joint954.dig (if j<125 then x1 else y1) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_1,Int.toNat_of_nonneg (pos_1)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

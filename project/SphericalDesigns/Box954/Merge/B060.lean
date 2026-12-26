import SphericalDesigns.Box954.Merge.W060
import SphericalDesigns.Adjoint954.R060
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T060
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_60(n:Fin 15)(j:ℕ):
 termQ 1 2 (muls[60]!) z60 j n.val =
 (2^20*extterm false n ((2:ℤ)-(j:ℤ))-muR060*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR060.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products60 n
 have mu:muls[60]!=muR060:=by decide +kernel
 rw[mu];exact joint_row_table WR060 false n 2 muR060 z60 j (checkR060 true) p.1 p.2
theorem weight_exact_60:(((List.range 250).map (fun j=>(WR060.w j).natAbs)).sum:Int)=wnum[60]!:=by
 have ew(j:ℕ):WR060.w j=Joint954.dig (if j<125 then x60 else y60) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_60,Int.toNat_of_nonneg (pos_60)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

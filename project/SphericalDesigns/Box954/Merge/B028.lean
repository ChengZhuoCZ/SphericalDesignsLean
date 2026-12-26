import SphericalDesigns.Box954.Merge.W028
import SphericalDesigns.Adjoint954.R028
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T028
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_28(n:Fin 15)(j:ℕ):
 termQ 0 28 (muls[28]!) z28 j n.val =
 (2^20*extterm true n ((28:ℤ)-(j:ℤ))-muR028*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR028.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products28 n
 have mu:muls[28]!=muR028:=by decide +kernel
 rw[mu];exact joint_row_table WR028 true n 28 muR028 z28 j (checkR028 true) p.1 p.2
theorem weight_exact_28:(((List.range 250).map (fun j=>(WR028.w j).natAbs)).sum:Int)=wnum[28]!:=by
 have ew(j:ℕ):WR028.w j=Joint954.dig (if j<125 then x28 else y28) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_28,Int.toNat_of_nonneg (pos_28)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

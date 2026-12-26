import SphericalDesigns.Box954.Merge.W046
import SphericalDesigns.Adjoint954.R046
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T046
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_46(n:Fin 15)(j:ℕ):
 termQ 0 46 (muls[46]!) z46 j n.val =
 (2^20*extterm true n ((46:ℤ)-(j:ℤ))-muR046*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR046.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products46 n
 have mu:muls[46]!=muR046:=by decide +kernel
 rw[mu];exact joint_row_table WR046 true n 46 muR046 z46 j (checkR046 true) p.1 p.2
theorem weight_exact_46:(((List.range 250).map (fun j=>(WR046.w j).natAbs)).sum:Int)=wnum[46]!:=by
 have ew(j:ℕ):WR046.w j=Joint954.dig (if j<125 then x46 else y46) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_46,Int.toNat_of_nonneg (pos_46)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

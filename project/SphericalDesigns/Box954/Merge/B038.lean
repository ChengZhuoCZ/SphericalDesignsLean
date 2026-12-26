import SphericalDesigns.Box954.Merge.W038
import SphericalDesigns.Adjoint954.R038
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T038
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_38(n:Fin 15)(j:ℕ):
 termQ 0 38 (muls[38]!) z38 j n.val =
 (2^20*extterm true n ((38:ℤ)-(j:ℤ))-muR038*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR038.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products38 n
 have mu:muls[38]!=muR038:=by decide +kernel
 rw[mu];exact joint_row_table WR038 true n 38 muR038 z38 j (checkR038 true) p.1 p.2
theorem weight_exact_38:(((List.range 250).map (fun j=>(WR038.w j).natAbs)).sum:Int)=wnum[38]!:=by
 have ew(j:ℕ):WR038.w j=Joint954.dig (if j<125 then x38 else y38) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_38,Int.toNat_of_nonneg (pos_38)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

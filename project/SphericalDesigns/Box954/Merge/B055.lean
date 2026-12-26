import SphericalDesigns.Box954.Merge.W055
import SphericalDesigns.Adjoint954.R055
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T055
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_55(n:Fin 15)(j:ℕ):
 termQ 0 55 (muls[55]!) z55 j n.val =
 (2^20*extterm true n ((55:ℤ)-(j:ℤ))-muR055*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR055.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products55 n
 have mu:muls[55]!=muR055:=by decide +kernel
 rw[mu];exact joint_row_table WR055 true n 55 muR055 z55 j (checkR055 true) p.1 p.2
theorem weight_exact_55:(((List.range 250).map (fun j=>(WR055.w j).natAbs)).sum:Int)=wnum[55]!:=by
 have ew(j:ℕ):WR055.w j=Joint954.dig (if j<125 then x55 else y55) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_55,Int.toNat_of_nonneg (pos_55)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

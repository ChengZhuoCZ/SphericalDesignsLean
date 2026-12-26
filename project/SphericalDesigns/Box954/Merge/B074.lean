import SphericalDesigns.Box954.Merge.W074
import SphericalDesigns.Adjoint954.R074
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T074
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_74(n:Fin 15)(j:ℕ):
 termQ 1 16 (muls[74]!) z74 j n.val =
 (2^20*extterm false n ((16:ℤ)-(j:ℤ))-muR074*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR074.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products74 n
 have mu:muls[74]!=muR074:=by decide +kernel
 rw[mu];exact joint_row_table WR074 false n 16 muR074 z74 j (checkR074 true) p.1 p.2
theorem weight_exact_74:(((List.range 250).map (fun j=>(WR074.w j).natAbs)).sum:Int)=wnum[74]!:=by
 have ew(j:ℕ):WR074.w j=Joint954.dig (if j<125 then x74 else y74) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_74,Int.toNat_of_nonneg (pos_74)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

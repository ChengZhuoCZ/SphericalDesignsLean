import SphericalDesigns.Box954.Merge.W044
import SphericalDesigns.Adjoint954.R044
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T044
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_44(n:Fin 15)(j:ℕ):
 termQ 0 44 (muls[44]!) z44 j n.val =
 (2^20*extterm true n ((44:ℤ)-(j:ℤ))-muR044*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR044.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products44 n
 have mu:muls[44]!=muR044:=by decide +kernel
 rw[mu];exact joint_row_table WR044 true n 44 muR044 z44 j (checkR044 true) p.1 p.2
theorem weight_exact_44:(((List.range 250).map (fun j=>(WR044.w j).natAbs)).sum:Int)=wnum[44]!:=by
 have ew(j:ℕ):WR044.w j=Joint954.dig (if j<125 then x44 else y44) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_44,Int.toNat_of_nonneg (pos_44)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

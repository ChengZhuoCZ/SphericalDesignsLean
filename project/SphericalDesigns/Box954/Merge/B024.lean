import SphericalDesigns.Box954.Merge.W024
import SphericalDesigns.Adjoint954.R024
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T024
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_24(n:Fin 15)(j:ℕ):
 termQ 0 24 (muls[24]!) z24 j n.val =
 (2^20*extterm true n ((24:ℤ)-(j:ℤ))-muR024*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR024.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products24 n
 have mu:muls[24]!=muR024:=by decide +kernel
 rw[mu];exact joint_row_table WR024 true n 24 muR024 z24 j (checkR024 true) p.1 p.2
theorem weight_exact_24:(((List.range 250).map (fun j=>(WR024.w j).natAbs)).sum:Int)=wnum[24]!:=by
 have ew(j:ℕ):WR024.w j=Joint954.dig (if j<125 then x24 else y24) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_24,Int.toNat_of_nonneg (pos_24)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

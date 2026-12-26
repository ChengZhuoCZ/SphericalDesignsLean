import SphericalDesigns.Box954.Merge.W066
import SphericalDesigns.Adjoint954.R066
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T066
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_66(n:Fin 15)(j:ℕ):
 termQ 1 8 (muls[66]!) z66 j n.val =
 (2^20*extterm false n ((8:ℤ)-(j:ℤ))-muR066*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR066.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products66 n
 have mu:muls[66]!=muR066:=by decide +kernel
 rw[mu];exact joint_row_table WR066 false n 8 muR066 z66 j (checkR066 true) p.1 p.2
theorem weight_exact_66:(((List.range 250).map (fun j=>(WR066.w j).natAbs)).sum:Int)=wnum[66]!:=by
 have ew(j:ℕ):WR066.w j=Joint954.dig (if j<125 then x66 else y66) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_66,Int.toNat_of_nonneg (pos_66)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

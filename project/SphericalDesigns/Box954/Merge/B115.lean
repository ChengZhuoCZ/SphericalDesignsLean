import SphericalDesigns.Box954.Merge.W115
import SphericalDesigns.Adjoint954.R115
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T115
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_115(n:Fin 15)(j:ℕ):
 termQ 1 57 (muls[115]!) z115 j n.val =
 (2^20*extterm false n ((57:ℤ)-(j:ℤ))-muR115*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR115.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products115 n
 have mu:muls[115]!=muR115:=by decide +kernel
 rw[mu];exact joint_row_table WR115 false n 57 muR115 z115 j (checkR115 true) p.1 p.2
theorem weight_exact_115:(((List.range 250).map (fun j=>(WR115.w j).natAbs)).sum:Int)=wnum[115]!:=by
 have ew(j:ℕ):WR115.w j=Joint954.dig (if j<125 then x115 else y115) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_115,Int.toNat_of_nonneg (pos_115)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

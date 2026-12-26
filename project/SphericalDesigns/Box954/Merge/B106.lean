import SphericalDesigns.Box954.Merge.W106
import SphericalDesigns.Adjoint954.R106
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T106
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_106(n:Fin 15)(j:ℕ):
 termQ 1 48 (muls[106]!) z106 j n.val =
 (2^20*extterm false n ((48:ℤ)-(j:ℤ))-muR106*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR106.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products106 n
 have mu:muls[106]!=muR106:=by decide +kernel
 rw[mu];exact joint_row_table WR106 false n 48 muR106 z106 j (checkR106 true) p.1 p.2
theorem weight_exact_106:(((List.range 250).map (fun j=>(WR106.w j).natAbs)).sum:Int)=wnum[106]!:=by
 have ew(j:ℕ):WR106.w j=Joint954.dig (if j<125 then x106 else y106) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_106,Int.toNat_of_nonneg (pos_106)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

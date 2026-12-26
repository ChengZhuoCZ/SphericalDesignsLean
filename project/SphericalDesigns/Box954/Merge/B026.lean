import SphericalDesigns.Box954.Merge.W026
import SphericalDesigns.Adjoint954.R026
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T026
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_26(n:Fin 15)(j:ℕ):
 termQ 0 26 (muls[26]!) z26 j n.val =
 (2^20*extterm true n ((26:ℤ)-(j:ℤ))-muR026*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR026.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products26 n
 have mu:muls[26]!=muR026:=by decide +kernel
 rw[mu];exact joint_row_table WR026 true n 26 muR026 z26 j (checkR026 true) p.1 p.2
theorem weight_exact_26:(((List.range 250).map (fun j=>(WR026.w j).natAbs)).sum:Int)=wnum[26]!:=by
 have ew(j:ℕ):WR026.w j=Joint954.dig (if j<125 then x26 else y26) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_26,Int.toNat_of_nonneg (pos_26)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

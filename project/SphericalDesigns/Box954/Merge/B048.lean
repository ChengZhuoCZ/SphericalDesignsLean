import SphericalDesigns.Box954.Merge.W048
import SphericalDesigns.Adjoint954.R048
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T048
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_48(n:Fin 15)(j:ℕ):
 termQ 0 48 (muls[48]!) z48 j n.val =
 (2^20*extterm true n ((48:ℤ)-(j:ℤ))-muR048*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR048.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products48 n
 have mu:muls[48]!=muR048:=by decide +kernel
 rw[mu];exact joint_row_table WR048 true n 48 muR048 z48 j (checkR048 true) p.1 p.2
theorem weight_exact_48:(((List.range 250).map (fun j=>(WR048.w j).natAbs)).sum:Int)=wnum[48]!:=by
 have ew(j:ℕ):WR048.w j=Joint954.dig (if j<125 then x48 else y48) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_48,Int.toNat_of_nonneg (pos_48)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

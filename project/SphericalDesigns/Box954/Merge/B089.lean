import SphericalDesigns.Box954.Merge.W089
import SphericalDesigns.Adjoint954.R089
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T089
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_89(n:Fin 15)(j:ℕ):
 termQ 1 31 (muls[89]!) z89 j n.val =
 (2^20*extterm false n ((31:ℤ)-(j:ℤ))-muR089*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR089.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products89 n
 have mu:muls[89]!=muR089:=by decide +kernel
 rw[mu];exact joint_row_table WR089 false n 31 muR089 z89 j (checkR089 true) p.1 p.2
theorem weight_exact_89:(((List.range 250).map (fun j=>(WR089.w j).natAbs)).sum:Int)=wnum[89]!:=by
 have ew(j:ℕ):WR089.w j=Joint954.dig (if j<125 then x89 else y89) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_89,Int.toNat_of_nonneg (pos_89)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

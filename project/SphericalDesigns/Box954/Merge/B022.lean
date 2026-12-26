import SphericalDesigns.Box954.Merge.W022
import SphericalDesigns.Adjoint954.R022
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T022
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_22(n:Fin 15)(j:ℕ):
 termQ 0 22 (muls[22]!) z22 j n.val =
 (2^20*extterm true n ((22:ℤ)-(j:ℤ))-muR022*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR022.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products22 n
 have mu:muls[22]!=muR022:=by decide +kernel
 rw[mu];exact joint_row_table WR022 true n 22 muR022 z22 j (checkR022 true) p.1 p.2
theorem weight_exact_22:(((List.range 250).map (fun j=>(WR022.w j).natAbs)).sum:Int)=wnum[22]!:=by
 have ew(j:ℕ):WR022.w j=Joint954.dig (if j<125 then x22 else y22) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_22,Int.toNat_of_nonneg (pos_22)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

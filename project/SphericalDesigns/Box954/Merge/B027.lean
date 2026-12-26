import SphericalDesigns.Box954.Merge.W027
import SphericalDesigns.Adjoint954.R027
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T027
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_27(n:Fin 15)(j:ℕ):
 termQ 0 27 (muls[27]!) z27 j n.val =
 (2^20*extterm true n ((27:ℤ)-(j:ℤ))-muR027*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR027.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products27 n
 have mu:muls[27]!=muR027:=by decide +kernel
 rw[mu];exact joint_row_table WR027 true n 27 muR027 z27 j (checkR027 true) p.1 p.2
theorem weight_exact_27:(((List.range 250).map (fun j=>(WR027.w j).natAbs)).sum:Int)=wnum[27]!:=by
 have ew(j:ℕ):WR027.w j=Joint954.dig (if j<125 then x27 else y27) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_27,Int.toNat_of_nonneg (pos_27)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

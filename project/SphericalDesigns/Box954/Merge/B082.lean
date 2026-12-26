import SphericalDesigns.Box954.Merge.W082
import SphericalDesigns.Adjoint954.R082
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T082
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_82(n:Fin 15)(j:ℕ):
 termQ 1 24 (muls[82]!) z82 j n.val =
 (2^20*extterm false n ((24:ℤ)-(j:ℤ))-muR082*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR082.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products82 n
 have mu:muls[82]!=muR082:=by decide +kernel
 rw[mu];exact joint_row_table WR082 false n 24 muR082 z82 j (checkR082 true) p.1 p.2
theorem weight_exact_82:(((List.range 250).map (fun j=>(WR082.w j).natAbs)).sum:Int)=wnum[82]!:=by
 have ew(j:ℕ):WR082.w j=Joint954.dig (if j<125 then x82 else y82) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_82,Int.toNat_of_nonneg (pos_82)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

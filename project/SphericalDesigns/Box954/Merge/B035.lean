import SphericalDesigns.Box954.Merge.W035
import SphericalDesigns.Adjoint954.R035
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T035
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_35(n:Fin 15)(j:ℕ):
 termQ 0 35 (muls[35]!) z35 j n.val =
 (2^20*extterm true n ((35:ℤ)-(j:ℤ))-muR035*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR035.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products35 n
 have mu:muls[35]!=muR035:=by decide +kernel
 rw[mu];exact joint_row_table WR035 true n 35 muR035 z35 j (checkR035 true) p.1 p.2
theorem weight_exact_35:(((List.range 250).map (fun j=>(WR035.w j).natAbs)).sum:Int)=wnum[35]!:=by
 have ew(j:ℕ):WR035.w j=Joint954.dig (if j<125 then x35 else y35) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_35,Int.toNat_of_nonneg (pos_35)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W075
import SphericalDesigns.Adjoint954.R075
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T075
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_75(n:Fin 15)(j:ℕ):
 termQ 1 17 (muls[75]!) z75 j n.val =
 (2^20*extterm false n ((17:ℤ)-(j:ℤ))-muR075*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR075.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products75 n
 have mu:muls[75]!=muR075:=by decide +kernel
 rw[mu];exact joint_row_table WR075 false n 17 muR075 z75 j (checkR075 true) p.1 p.2
theorem weight_exact_75:(((List.range 250).map (fun j=>(WR075.w j).natAbs)).sum:Int)=wnum[75]!:=by
 have ew(j:ℕ):WR075.w j=Joint954.dig (if j<125 then x75 else y75) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_75,Int.toNat_of_nonneg (pos_75)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W011
import SphericalDesigns.Adjoint954.R011
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T011
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_11(n:Fin 15)(j:ℕ):
 termQ 0 11 (muls[11]!) z11 j n.val =
 (2^20*extterm true n ((11:ℤ)-(j:ℤ))-muR011*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR011.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products11 n
 have mu:muls[11]!=muR011:=by decide +kernel
 rw[mu];exact joint_row_table WR011 true n 11 muR011 z11 j (checkR011 true) p.1 p.2
theorem weight_exact_11:(((List.range 250).map (fun j=>(WR011.w j).natAbs)).sum:Int)=wnum[11]!:=by
 have ew(j:ℕ):WR011.w j=Joint954.dig (if j<125 then x11 else y11) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_11,Int.toNat_of_nonneg (pos_11)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W051
import SphericalDesigns.Adjoint954.R051
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T051
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_51(n:Fin 15)(j:ℕ):
 termQ 0 51 (muls[51]!) z51 j n.val =
 (2^20*extterm true n ((51:ℤ)-(j:ℤ))-muR051*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR051.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products51 n
 have mu:muls[51]!=muR051:=by decide +kernel
 rw[mu];exact joint_row_table WR051 true n 51 muR051 z51 j (checkR051 true) p.1 p.2
theorem weight_exact_51:(((List.range 250).map (fun j=>(WR051.w j).natAbs)).sum:Int)=wnum[51]!:=by
 have ew(j:ℕ):WR051.w j=Joint954.dig (if j<125 then x51 else y51) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_51,Int.toNat_of_nonneg (pos_51)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

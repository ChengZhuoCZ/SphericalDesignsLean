import SphericalDesigns.Box954.Merge.W110
import SphericalDesigns.Adjoint954.R110
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T110
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_110(n:Fin 15)(j:ℕ):
 termQ 1 52 (muls[110]!) z110 j n.val =
 (2^20*extterm false n ((52:ℤ)-(j:ℤ))-muR110*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR110.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products110 n
 have mu:muls[110]!=muR110:=by decide +kernel
 rw[mu];exact joint_row_table WR110 false n 52 muR110 z110 j (checkR110 true) p.1 p.2
theorem weight_exact_110:(((List.range 250).map (fun j=>(WR110.w j).natAbs)).sum:Int)=wnum[110]!:=by
 have ew(j:ℕ):WR110.w j=Joint954.dig (if j<125 then x110 else y110) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_110,Int.toNat_of_nonneg (pos_110)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

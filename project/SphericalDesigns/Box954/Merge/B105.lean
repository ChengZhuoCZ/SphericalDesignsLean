import SphericalDesigns.Box954.Merge.W105
import SphericalDesigns.Adjoint954.R105
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T105
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_105(n:Fin 15)(j:ℕ):
 termQ 1 47 (muls[105]!) z105 j n.val =
 (2^20*extterm false n ((47:ℤ)-(j:ℤ))-muR105*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR105.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products105 n
 have mu:muls[105]!=muR105:=by decide +kernel
 rw[mu];exact joint_row_table WR105 false n 47 muR105 z105 j (checkR105 true) p.1 p.2
theorem weight_exact_105:(((List.range 250).map (fun j=>(WR105.w j).natAbs)).sum:Int)=wnum[105]!:=by
 have ew(j:ℕ):WR105.w j=Joint954.dig (if j<125 then x105 else y105) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_105,Int.toNat_of_nonneg (pos_105)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

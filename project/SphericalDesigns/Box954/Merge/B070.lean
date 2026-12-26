import SphericalDesigns.Box954.Merge.W070
import SphericalDesigns.Adjoint954.R070
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T070
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_70(n:Fin 15)(j:ℕ):
 termQ 1 12 (muls[70]!) z70 j n.val =
 (2^20*extterm false n ((12:ℤ)-(j:ℤ))-muR070*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR070.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products70 n
 have mu:muls[70]!=muR070:=by decide +kernel
 rw[mu];exact joint_row_table WR070 false n 12 muR070 z70 j (checkR070 true) p.1 p.2
theorem weight_exact_70:(((List.range 250).map (fun j=>(WR070.w j).natAbs)).sum:Int)=wnum[70]!:=by
 have ew(j:ℕ):WR070.w j=Joint954.dig (if j<125 then x70 else y70) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_70,Int.toNat_of_nonneg (pos_70)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

import SphericalDesigns.Box954.Merge.W013
import SphericalDesigns.Adjoint954.R013
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T013
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_13(n:Fin 15)(j:ℕ):
 termQ 0 13 (muls[13]!) z13 j n.val =
 (2^20*extterm true n ((13:ℤ)-(j:ℤ))-muR013*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR013.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products13 n
 have mu:muls[13]!=muR013:=by decide +kernel
 rw[mu];exact joint_row_table WR013 true n 13 muR013 z13 j (checkR013 true) p.1 p.2
theorem weight_exact_13:(((List.range 250).map (fun j=>(WR013.w j).natAbs)).sum:Int)=wnum[13]!:=by
 have ew(j:ℕ):WR013.w j=Joint954.dig (if j<125 then x13 else y13) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_13,Int.toNat_of_nonneg (pos_13)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links

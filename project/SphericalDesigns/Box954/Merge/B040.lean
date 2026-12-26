import SphericalDesigns.Box954.Merge.W040
import SphericalDesigns.Adjoint954.R040
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T040
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_40(n:Fin 15)(j:ℕ):
 termQ 0 40 (muls[40]!) z40 j n.val =
 (2^20*extterm true n ((40:ℤ)-(j:ℤ))-muR040*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR040.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products40 n
 have mu:muls[40]!=muR040:=by decide +kernel
 rw[mu];exact joint_row_table WR040 true n 40 muR040 z40 j (checkR040 true) p.1 p.2
theorem weight_exact_40:(((List.range 250).map (fun j=>(WR040.w j).natAbs)).sum:Int)=wnum[40]!:=by
 have ew(j:ℕ):WR040.w j=Joint954.dig (if j<125 then x40 else y40) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_40,Int.toNat_of_nonneg (pos_40)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
